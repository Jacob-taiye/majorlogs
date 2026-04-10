<?php
/**
 * virtual_numbers.php — Virtual OTP Number API
 * Fixes applied:
 *  1. ob_start() kept active until final output — no early ob_end_clean()
 *  2. Global exception + error handler so all errors return clean JSON (never HTML 500)
 *  3. $db validated immediately after config.php is loaded
 *  4. smsGet() uses cURL instead of file_get_contents (works even if allow_url_fopen is off)
 *  5. header() moved to just before final output so it is never discarded
 *  6. getBody() reads php://input only once and caches the result (safe for all actions)
 */

ob_start(); // Keep buffering ON for the entire request

session_start();

// ── Global error/exception handlers ─────────────────────────────────────────
// These ensure that any fatal error or uncaught exception returns JSON, not an
// HTML error page, which was producing the 500 + "Unexpected end of JSON" you saw.

set_exception_handler(function (Throwable $e): void {
    ob_clean();
    header('Content-Type: application/json');
    echo json_encode([
        'success' => false,
        'message' => 'Server error: ' . $e->getMessage(),
    ]);
    exit;
});

set_error_handler(function (int $errno, string $errstr): bool {
    // Convert any PHP error/warning into an exception so the handler above catches it
    throw new ErrorException($errstr, 0, $errno);
});

// ── Load config ──────────────────────────────────────────────────────────────
// config.php uses a Database singleton — it does NOT set $db directly.
// It also calls die() on failure which would output plain text and break JSON.
// We intercept that with a shutdown function before loading.

register_shutdown_function(function (): void {
    $err = error_get_last();
    // Only intercept fatal errors that weren't already handled
    if ($err && in_array($err['type'], [E_ERROR, E_PARSE, E_CORE_ERROR, E_COMPILE_ERROR])) {
        ob_clean();
        header('Content-Type: application/json');
        echo json_encode(['success' => false, 'message' => 'Fatal server error. Contact admin.']);
    }
});

require_once '../BACKEND/config.php';

// ── Get DB connection via config's getDB() helper ────────────────────────────
// config.php exposes getDB() which returns the PDO instance from the singleton.
// $db is never set directly by config — that was the root cause of the 500 errors.
try {
    $db = getDB();
} catch (Throwable $e) {
    ob_clean();
    header('Content-Type: application/json');
    echo json_encode(['success' => false, 'message' => 'Database connection failed: ' . $e->getMessage()]);
    exit;
}

if (!($db instanceof PDO)) {
    ob_clean();
    header('Content-Type: application/json');
    echo json_encode(['success' => false, 'message' => 'Database connection failed. Contact admin.']);
    exit;
}

// ── Auth check ───────────────────────────────────────────────────────────────
if (empty($_SESSION['user_id'])) {
    ob_clean();
    header('Content-Type: application/json');
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}
$userId = (int) $_SESSION['user_id'];

// ── Helper functions ─────────────────────────────────────────────────────────

function jsonOK(array $data = [], string $msg = 'OK'): void
{
    ob_clean();
    header('Content-Type: application/json');
    echo json_encode(['success' => true, 'message' => $msg, 'data' => $data]);
    exit;
}

function jsonFail(string $msg): void
{
    ob_clean();
    header('Content-Type: application/json');
    echo json_encode(['success' => false, 'message' => $msg]);
    exit;
}

// Cache the decoded body so php://input is only read once per request
function getBody(): array
{
    static $cache = null;
    if ($cache !== null) {
        return $cache;
    }
    $raw   = file_get_contents('php://input');
    $cache = $raw ? (json_decode($raw, true) ?? []) : [];
    return is_array($cache) ? $cache : $_POST;
}

/**
 * HTTP GET via cURL — works even when allow_url_fopen is disabled on shared hosts.
 * Falls back gracefully and returns an empty string on failure.
 */
function smsGet(string $url, string $key, array $params): string
{
    $params['api_key'] = $key;
    $fullUrl           = $url . '?' . http_build_query($params);

    if (function_exists('curl_init')) {
        $ch = curl_init($fullUrl);
        curl_setopt_array($ch, [
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT        => 20,
            CURLOPT_CONNECTTIMEOUT => 10,
            CURLOPT_SSL_VERIFYPEER => true,   // keep SSL verification ON in production
            CURLOPT_FOLLOWLOCATION => true,
            CURLOPT_MAXREDIRS      => 3,
            CURLOPT_USERAGENT      => 'MuBlog-VirtualNumbers/1.0',
        ]);
        $response = curl_exec($ch);
        $error    = curl_error($ch);
        curl_close($ch);

        if ($response !== false && $error === '') {
            return trim($response);
        }
        // Log cURL error silently (visible in server error_log, not in response)
        error_log("smsGet cURL error for $fullUrl : $error");
        return '';
    }

    // Fallback: file_get_contents (if cURL is somehow unavailable)
    $r = @file_get_contents($fullUrl);
    return $r !== false ? trim($r) : '';
}

/**
 * Debit the user's wallet inside a transaction.
 * Returns ['ok'=>true, 'tx_id'=>int] or ['ok'=>false, 'msg'=>string].
 */
function debitWallet(PDO $db, int $uid, float $amt, string $desc): array
{
    try {
        $db->beginTransaction();

        $s = $db->prepare("SELECT balance FROM users WHERE id = ? FOR UPDATE");
        $s->execute([$uid]);
        $u = $s->fetch(PDO::FETCH_ASSOC);

        if (!$u || (float) $u['balance'] < $amt) {
            $db->rollBack();
            return ['ok' => false, 'msg' => 'Insufficient balance'];
        }

        $db->prepare("UPDATE users SET balance = balance - ? WHERE id = ?")
           ->execute([$amt, $uid]);

        $db->prepare(
            "INSERT INTO transactions (user_id, type, amount, description, status, created_at)
             VALUES (?, 'virtual_number', ?, ?, 'completed', NOW())"
        )->execute([$uid, $amt, $desc]);

        $txId = (int) $db->lastInsertId();
        $db->commit();
        return ['ok' => true, 'tx_id' => $txId];

    } catch (Exception $e) {
        if ($db->inTransaction()) {
            $db->rollBack();
        }
        return ['ok' => false, 'msg' => $e->getMessage()];
    }
}

/**
 * Credit (refund) the user's wallet.
 * Errors are swallowed — a failed refund should be investigated via logs, not crash the response.
 */
function refundWallet(PDO $db, int $uid, float $amt, string $desc): void
{
    try {
        $db->prepare("UPDATE users SET balance = balance + ? WHERE id = ?")
           ->execute([$amt, $uid]);

        $db->prepare(
            "INSERT INTO transactions (user_id, type, amount, description, status, created_at)
             VALUES (?, 'virtual_number', ?, ?, 'refund', NOW())"
        )->execute([$uid, $amt, $desc]);

    } catch (Exception $e) {
        error_log("refundWallet failed for uid=$uid amt=$amt: " . $e->getMessage());
    }
}

// ── Ensure virtual_numbers table exists ──────────────────────────────────────
try {
    $db->exec("CREATE TABLE IF NOT EXISTS virtual_numbers (
        id             INT AUTO_INCREMENT PRIMARY KEY,
        user_id        INT NOT NULL,
        transaction_id INT DEFAULT 0,
        external_id    VARCHAR(50) DEFAULT '',
        country        VARCHAR(10) DEFAULT '',
        service        VARCHAR(30) DEFAULT '',
        phone_number   VARCHAR(30) DEFAULT '',
        sms_code       VARCHAR(100) DEFAULT '',
        status         ENUM('waiting','received','cancelled','expired') DEFAULT 'waiting',
        expires_at     DATETIME,
        created_at     DATETIME DEFAULT CURRENT_TIMESTAMP,
        INDEX idx_user_id (user_id),
        INDEX idx_external_id (external_id)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
} catch (Exception $e) {
    // Table probably already exists — safe to ignore
    error_log("virtual_numbers table check: " . $e->getMessage());
}

// ── Config values ─────────────────────────────────────────────────────────────
$API_KEY = defined('SMSPROXY_API_KEY') ? SMSPROXY_API_KEY
         : (defined('SMS_PROXY_KEY')   ? SMS_PROXY_KEY : '');

$BASE   = 'https://verify.jejelayelogs.com.ng/smsproxy/api_b.php';
$MARKUP = defined('SMS_PROFIT_MARGIN') ? (float) SMS_PROFIT_MARGIN : 1.5;
$RATE   = defined('SMS_EXCHANGE_RATE') ? (int)   SMS_EXCHANGE_RATE  : 1600;

// ── Route the request ─────────────────────────────────────────────────────────
// Reads action from GET, POST, or JSON body — in that priority order.
$body   = getBody();
$action = trim($_GET['action'] ?? $_POST['action'] ?? $body['action'] ?? '');

// ── ACTION: get-countries ────────────────────────────────────────────────────
if ($action === 'get-countries') {
    jsonOK(['countries' => [
        ['id' => 0,    'name' => 'Russia'],
        ['id' => 1,    'name' => 'Ukraine'],
        ['id' => 2,    'name' => 'Kazakstan'],
        ['id' => 3,    'name' => 'China'],
        ['id' => 4,    'name' => 'Philippines'],
        ['id' => 5,    'name' => 'Myanmar'],
        ['id' => 6,    'name' => 'Indonesia'],
        ['id' => 7,    'name' => 'Malaysia'],
        ['id' => 8,    'name' => 'Kenya'],
        ['id' => 11,   'name' => 'Kyrgyzstan'],
        ['id' => 13,   'name' => 'Israel'],
        ['id' => 14,   'name' => 'Hong Kong'],
        ['id' => 15,   'name' => 'Poland'],
        ['id' => 16,   'name' => 'United Kingdom'],
        ['id' => 19,   'name' => 'Nigeria'],
        ['id' => 21,   'name' => 'Egypt'],
        ['id' => 23,   'name' => 'Ireland'],
        ['id' => 24,   'name' => 'Cambodia'],
        ['id' => 25,   'name' => 'Lao Peoples'],
        ['id' => 26,   'name' => 'Haiti'],
        ['id' => 29,   'name' => 'Serbia'],
        ['id' => 31,   'name' => 'South Africa'],
        ['id' => 32,   'name' => 'Romania'],
        ['id' => 33,   'name' => 'Colombia'],
        ['id' => 34,   'name' => 'Estonia'],
        ['id' => 36,   'name' => 'Canada'],
        ['id' => 37,   'name' => 'Morocco'],
        ['id' => 38,   'name' => 'Ghana'],
        ['id' => 39,   'name' => 'Argentina'],
        ['id' => 40,   'name' => 'Uzbekistan'],
        ['id' => 41,   'name' => 'Cameroon'],
        ['id' => 43,   'name' => 'Germany'],
        ['id' => 44,   'name' => 'Lithuania'],
        ['id' => 45,   'name' => 'Croatia'],
        ['id' => 46,   'name' => 'Sweden'],
        ['id' => 47,   'name' => 'Iraq'],
        ['id' => 48,   'name' => 'Netherlands'],
        ['id' => 49,   'name' => 'Latvia'],
        ['id' => 50,   'name' => 'Austria'],
        ['id' => 51,   'name' => 'Belarus'],
        ['id' => 52,   'name' => 'Thailand'],
        ['id' => 54,   'name' => 'Mexico'],
        ['id' => 56,   'name' => 'Spain'],
        ['id' => 59,   'name' => 'Slovenia'],
        ['id' => 60,   'name' => 'Bangladesh'],
        ['id' => 61,   'name' => 'Senegal'],
        ['id' => 63,   'name' => 'Czech Republic'],
        ['id' => 64,   'name' => 'Sri Lanka'],
        ['id' => 65,   'name' => 'Peru'],
        ['id' => 66,   'name' => 'Pakistan'],
        ['id' => 67,   'name' => 'New Zealand'],
        ['id' => 70,   'name' => 'Venezuela'],
        ['id' => 73,   'name' => 'Brazil'],
        ['id' => 77,   'name' => 'Cyprus'],
        ['id' => 78,   'name' => 'France'],
        ['id' => 82,   'name' => 'Belgium'],
        ['id' => 83,   'name' => 'Bulgaria'],
        ['id' => 84,   'name' => 'Hungary'],
        ['id' => 85,   'name' => 'Moldova'],
        ['id' => 86,   'name' => 'Italy'],
        ['id' => 87,   'name' => 'Paraguay'],
        ['id' => 92,   'name' => 'Bolivia'],
        ['id' => 94,   'name' => 'Guatemala'],
        ['id' => 95,   'name' => 'United Arab Emirates'],
        ['id' => 108,  'name' => 'Bosnia And Herzegovina'],
        ['id' => 109,  'name' => 'Dominican Republic'],
        ['id' => 117,  'name' => 'Portugal'],
        ['id' => 128,  'name' => 'Georgia'],
        ['id' => 129,  'name' => 'Greece'],
        ['id' => 141,  'name' => 'Slovakia'],
        ['id' => 143,  'name' => 'Tajikistan'],
        ['id' => 148,  'name' => 'Armenia'],
        ['id' => 151,  'name' => 'Chile'],
        ['id' => 163,  'name' => 'Finland'],
        ['id' => 171,  'name' => 'Montenegro'],
        ['id' => 172,  'name' => 'Denmark'],
        ['id' => 173,  'name' => 'Switzerland'],
        ['id' => 174,  'name' => 'Norway'],
        ['id' => 175,  'name' => 'Australia'],
        ['id' => 182,  'name' => 'Japan'],
        ['id' => 183,  'name' => 'Macedonia'],
        ['id' => 187,  'name' => 'United States'],
        ['id' => 196,  'name' => 'Singapore'],
        ['id' => 199,  'name' => 'Malta'],
        ['id' => 201,  'name' => 'Gibraltar'],
        ['id' => 1002, 'name' => 'Korea'],
    ]]);
}

// ── ACTION: get-services ─────────────────────────────────────────────────────
if ($action === 'get-services') {
    $cid = (int) ($_GET['country'] ?? $body['country'] ?? 19);

    $map = [
        'wa' => ['WhatsApp',  '#25d366'],
        'fb' => ['Facebook',  '#1877f2'],
        'tg' => ['Telegram',  '#2ca5e0'],
        'go' => ['Google',    '#ea4335'],
        'ig' => ['Instagram', '#e1306c'],
        'tw' => ['Twitter',   '#1da1f2'],
        'tk' => ['TikTok',    '#010101'],
        'ds' => ['Discord',   '#5865f2'],
        'nf' => ['Netflix',   '#e50914'],
        'am' => ['Amazon',    '#ff9900'],
    ];

    if ($API_KEY) {
        $raw  = smsGet($BASE, $API_KEY, ['action' => 'getPrices', 'country' => $cid]);
        $data = ($raw !== '') ? json_decode($raw, true) : null;

        if (is_array($data)) {
            $cd = $data[(string) $cid] ?? $data[$cid] ?? null;

            if ($cd && is_array($cd)) {
                $svcs = [];
                foreach ($cd as $code => $info) {
                    $cnt = (int) ($info['count'] ?? 0);
                    if ($cnt <= 0) continue;

                    $ngn    = (int) ceil((float) ($info['cost'] ?? 0) * $RATE * $MARKUP);
                    $meta   = $map[$code] ?? [ucfirst($code), '#6b8ba4'];
                    $svcs[] = [
                        'code'  => $code,
                        'name'  => $meta[0],
                        'color' => $meta[1],
                        'cost'  => $ngn,
                        'count' => $cnt,
                    ];
                }

                if (!empty($svcs)) {
                    usort($svcs, fn ($a, $b) => strcmp($a['name'], $b['name']));
                    jsonOK(['services' => $svcs, 'source' => 'live']);
                }
            }
        }
    }

    // Demo fallback (shown when API key is missing or provider returns nothing)
    jsonOK(['services' => [
        ['code' => 'wa', 'name' => 'WhatsApp',  'color' => '#25d366', 'cost' => 350, 'count' => 45],
        ['code' => 'fb', 'name' => 'Facebook',  'color' => '#1877f2', 'cost' => 320, 'count' => 38],
        ['code' => 'tg', 'name' => 'Telegram',  'color' => '#2ca5e0', 'cost' => 280, 'count' => 52],
        ['code' => 'go', 'name' => 'Google',    'color' => '#ea4335', 'cost' => 260, 'count' => 29],
        ['code' => 'ig', 'name' => 'Instagram', 'color' => '#e1306c', 'cost' => 300, 'count' => 41],
        ['code' => 'tw', 'name' => 'Twitter',   'color' => '#1da1f2', 'cost' => 290, 'count' => 33],
        ['code' => 'tk', 'name' => 'TikTok',    'color' => '#010101', 'cost' => 310, 'count' => 27],
        ['code' => 'ds', 'name' => 'Discord',   'color' => '#5865f2', 'cost' => 270, 'count' => 18],
    ], 'source' => 'demo']);
}

// ── ACTION: buy-number ───────────────────────────────────────────────────────
if ($action === 'buy-number') {
    $cid     = (int)   ($body['country'] ?? 19);
    $service = trim(    $body['service']  ?? '');
    $price   = (float) ($body['price']   ?? 0);

    if (!$service)    jsonFail('Please select a service.');
    if ($price <= 0)  jsonFail('Invalid price.');
    if (!$API_KEY)    jsonFail('SMS service not configured. Contact admin.');

    // Debit wallet first
    $w = debitWallet($db, $userId, $price, "$service OTP number");
    if (!$w['ok']) jsonFail($w['msg']);

    // Request number from provider
    $raw = smsGet($BASE, $API_KEY, ['action' => 'getNumber', 'service' => $service, 'country' => $cid]);

    if (str_starts_with($raw, 'ACCESS_NUMBER:')) {
        $parts = explode(':', $raw);
        if (count($parts) >= 3) {
            $extId   = trim($parts[1]);
            $phone   = trim($parts[2]);
            $expires = date('Y-m-d H:i:s', time() + 600);
            $rid     = 0;

            try {
                $db->prepare(
                    "INSERT INTO virtual_numbers
                     (user_id, transaction_id, external_id, country, service, phone_number, expires_at)
                     VALUES (?, ?, ?, ?, ?, ?, ?)"
                )->execute([$userId, $w['tx_id'], $extId, (string) $cid, $service, $phone, $expires]);

                $rid = (int) $db->lastInsertId();
            } catch (Exception $e) {
                error_log("buy-number insert failed: " . $e->getMessage());
            }

            jsonOK(
                ['record_id' => $rid, 'external_id' => $extId, 'number' => $phone, 'expires_at' => $expires, 'price' => $price],
                'Number assigned! Waiting for SMS...'
            );
        }
    }

    // Provider returned an error — refund the user
    $errorMap = [
        'BAD_KEY'            => 'API key error.',
        'NO_MONEY'           => 'Provider balance low.',
        'NO_NUMBERS'         => 'No numbers available for this service. Try another.',
        'BAD_SERVICE'        => 'Invalid service code.',
        'RATE_LIMIT_EXCEEDED'=> 'Too many requests. Please wait a moment.',
    ];
    $msg = $errorMap[$raw] ?? "Provider error: $raw";
    refundWallet($db, $userId, $price, 'Auto-refund: ' . $msg);
    jsonFail($msg . ' Your payment has been refunded.');
}

// ── ACTION: check-sms ────────────────────────────────────────────────────────
if ($action === 'check-sms') {
    $rid   = (int)  ($_GET['record_id']   ?? $body['record_id']   ?? 0);
    $extId = trim(   $_GET['external_id'] ?? $body['external_id'] ?? '');

    if ($rid) {
        try {
            $s = $db->prepare("SELECT * FROM virtual_numbers WHERE id = ? AND user_id = ? LIMIT 1");
            $s->execute([$rid, $userId]);
            $rec = $s->fetch(PDO::FETCH_ASSOC);

            if ($rec) {
                $extId = $rec['external_id'];

                if ($rec['status'] === 'received') {
                    jsonOK(['status' => 'received', 'code' => $rec['sms_code']]);
                }
                if ($rec['status'] === 'cancelled') {
                    jsonOK(['status' => 'cancelled']);
                }
                if ($rec['status'] === 'expired') {
                    jsonOK(['status' => 'expired']);
                }

                // Check if still waiting but time has run out
                if ($rec['status'] === 'waiting' && strtotime($rec['expires_at']) < time()) {
                    $db->prepare("UPDATE virtual_numbers SET status = 'expired' WHERE id = ?")
                       ->execute([$rid]);

                    try {
                        $tx  = $db->prepare("SELECT amount FROM transactions WHERE id = ? LIMIT 1");
                        $tx->execute([$rec['transaction_id']]);
                        $txr = $tx->fetch(PDO::FETCH_ASSOC);
                        if ($txr && (float) $txr['amount'] > 0) {
                            refundWallet($db, $userId, (float) $txr['amount'], 'Auto-refund: number expired');
                        }
                    } catch (Exception $e) {
                        error_log("check-sms expiry refund failed: " . $e->getMessage());
                    }

                    jsonOK(['status' => 'expired']);
                }
            }
        } catch (Exception $e) {
            error_log("check-sms DB error: " . $e->getMessage());
        }
    }

    if (!$extId) {
        jsonOK(['status' => 'waiting']);
    }

    // Poll the SMS provider
    $raw = smsGet($BASE, $API_KEY, ['action' => 'getStatus', 'id' => $extId]);

    if (str_starts_with($raw, 'STATUS_OK:')) {
        $code = substr($raw, 10);
        if ($rid) {
            try {
                $db->prepare("UPDATE virtual_numbers SET status = 'received', sms_code = ? WHERE id = ?")
                   ->execute([$code, $rid]);
            } catch (Exception $e) {
                error_log("check-sms update received failed: " . $e->getMessage());
            }
        }
        jsonOK(['status' => 'received', 'code' => $code]);
    }

    if ($raw === 'STATUS_CANCEL') {
        jsonOK(['status' => 'cancelled']);
    }

    jsonOK(['status' => 'waiting']);
}

// ── ACTION: cancel ───────────────────────────────────────────────────────────
if ($action === 'cancel') {
    $rid    = (int)  ($body['record_id']   ?? 0);
    $extId  = trim(   $body['external_id'] ?? '');
    $refund = 0.0;

    if ($rid) {
        try {
            $s = $db->prepare(
                "SELECT * FROM virtual_numbers WHERE id = ? AND user_id = ? AND status = 'waiting' LIMIT 1"
            );
            $s->execute([$rid, $userId]);
            $rec = $s->fetch(PDO::FETCH_ASSOC);

            if ($rec) {
                $extId = $rec['external_id'];

                // Tell provider to cancel (status=8 = cancel)
                if ($API_KEY && $extId) {
                    smsGet($BASE, $API_KEY, ['action' => 'setStatus', 'id' => $extId, 'status' => 8]);
                }

                $db->prepare("UPDATE virtual_numbers SET status = 'cancelled' WHERE id = ?")
                   ->execute([$rid]);

                try {
                    $tx  = $db->prepare("SELECT amount FROM transactions WHERE id = ? LIMIT 1");
                    $tx->execute([$rec['transaction_id']]);
                    $txr = $tx->fetch(PDO::FETCH_ASSOC);
                    if ($txr && (float) $txr['amount'] > 0) {
                        $refund = (float) $txr['amount'];
                        refundWallet($db, $userId, $refund, 'User cancelled');
                    }
                } catch (Exception $e) {
                    error_log("cancel refund failed: " . $e->getMessage());
                }
            }
        } catch (Exception $e) {
            error_log("cancel action DB error: " . $e->getMessage());
        }
    }

    jsonOK(
        ['refunded' => $refund],
        $refund > 0 ? "Cancelled. ₦{$refund} refunded." : 'Cancelled.'
    );
}

// ── ACTION: my-numbers ───────────────────────────────────────────────────────
if ($action === 'my-numbers') {
    try {
        $s = $db->prepare(
            "SELECT * FROM virtual_numbers WHERE user_id = ? ORDER BY id DESC LIMIT 20"
        );
        $s->execute([$userId]);
        jsonOK(['numbers' => $s->fetchAll(PDO::FETCH_ASSOC)]);
    } catch (Exception $e) {
        error_log("my-numbers DB error: " . $e->getMessage());
        jsonOK(['numbers' => []]);
    }
}

// ── Unknown action ────────────────────────────────────────────────────────────
jsonFail('Unknown action: ' . $action);