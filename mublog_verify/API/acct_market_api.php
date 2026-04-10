<?php
/**
 * acct_market_api.php — AcctMarketplace.com API Integration
 * Save as: API/acct_market_api.php
 *
 * Actions:
 *   get_market      — Load products for Social Logins tab (auto-syncs from API if DB empty/stale)
 *   sync_products   — Force a full resync from acctmarketplace.com
 *   buy             — Purchase an account; debits wallet, delivers logins
 *   check_balance   — Check your acctmarketplace.com wallet balance
 */

ob_start();
session_start();

// ── Global error handlers ────────────────────────────────────────────────────
set_exception_handler(function (Throwable $e): void {
    ob_clean();
    header('Content-Type: application/json');
    echo json_encode(['success' => false, 'message' => 'Server error: ' . $e->getMessage()]);
    exit;
});

set_error_handler(function (int $errno, string $errstr): bool {
    throw new ErrorException($errstr, 0, $errno);
});

register_shutdown_function(function (): void {
    $err = error_get_last();
    if ($err && in_array($err['type'], [E_ERROR, E_PARSE, E_CORE_ERROR, E_COMPILE_ERROR])) {
        ob_clean();
        header('Content-Type: application/json');
        echo json_encode(['success' => false, 'message' => 'Fatal server error. Contact admin.']);
    }
});

// ── Load config ───────────────────────────────────────────────────────────────
require_once '../BACKEND/config.php';

// ── IMPORTANT: Set your API key here OR define it in config.php as:
//   define('ACCT_MARKET_API_KEY', 'your_key_here');
$ACCT_API_KEY  = defined('ACCT_MARKET_API_KEY') ? ACCT_MARKET_API_KEY : 'YOUR_ACCT_MARKET_API_KEY_HERE';
$ACCT_BASE_URL = 'https://acctmarketplace.com/api/v1';

// Profit markup on top of supplier price (1.85 = 85% added on top of cost price)
// e.g. supplier charges ₦500 → you sell for ₦925
$MARKUP = defined('ACCT_MARKET_MARKUP') ? (float) ACCT_MARKET_MARKUP : 1.75;

// ── DB ────────────────────────────────────────────────────────────────────────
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
    echo json_encode(['success' => false, 'message' => 'Database connection failed.']);
    exit;
}

// ── Auth ──────────────────────────────────────────────────────────────────────
if (empty($_SESSION['user_id'])) {
    ob_clean();
    header('Content-Type: application/json');
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}
$userId = (int) $_SESSION['user_id'];

// ── Helpers ───────────────────────────────────────────────────────────────────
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

/**
 * HTTP GET via cURL. Returns decoded array or null on failure.
 */
function acctApiGet(string $baseUrl, string $apiKey, string $endpoint, array $params = []): ?array
{
    $params['api_key'] = $apiKey;
    $url = rtrim($baseUrl, '/') . '/' . ltrim($endpoint, '/') . '?' . http_build_query($params);

    if (function_exists('curl_init')) {
        $ch = curl_init($url);
        curl_setopt_array($ch, [
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT        => 30,
            CURLOPT_CONNECTTIMEOUT => 10,
            CURLOPT_SSL_VERIFYPEER => true,
            CURLOPT_FOLLOWLOCATION => true,
            CURLOPT_MAXREDIRS      => 3,
            CURLOPT_USERAGENT      => 'SocialMax-Dashboard/1.0',
        ]);
        $response = curl_exec($ch);
        $curlErr  = curl_error($ch);
        $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
        curl_close($ch);

        if ($response === false || $curlErr !== '') {
            error_log("[acct_market] cURL error for $url : $curlErr");
            return null;
        }
    } else {
        $response = @file_get_contents($url);
        if ($response === false) {
            error_log("[acct_market] file_get_contents failed for $url");
            return null;
        }
        $httpCode = 200;
    }

    $decoded = json_decode($response, true);
    if (!is_array($decoded)) {
        error_log("[acct_market] Non-JSON response (HTTP $httpCode): " . substr($response, 0, 300));
        return null;
    }

    return $decoded;
}

/**
 * Pull products from acctmarketplace.com and upsert into acct_market_products.
 * Returns ['inserted'=>N, 'updated'=>N] or null on API failure.
 */
function syncProductsFromAPI(PDO $db, string $baseUrl, string $apiKey, float $markup): ?array
{
    $result = acctApiGet($baseUrl, $apiKey, 'products');

    if (!$result || ($result['status'] ?? '') !== 'success') {
        error_log('[acct_market] sync failed — API response: ' . json_encode($result));
        return null;
    }

    $upsert = $db->prepare("
        INSERT INTO acct_market_products
            (external_id, category_id, category_name, title, external_price, price, stock, last_synced_at)
        VALUES
            (:ext_id, :cat_id, :cat_name, :title, :ext_price, :price, :stock, NOW())
        ON DUPLICATE KEY UPDATE
            category_id    = VALUES(category_id),
            category_name  = VALUES(category_name),
            title          = VALUES(title),
            external_price = VALUES(external_price),
            price          = VALUES(price),
            stock          = VALUES(stock),
            last_synced_at = NOW(),
            is_active      = 1
    ");

    $inserted = 0;
    $updated  = 0;

    foreach ($result['data'] ?? [] as $cat) {
        $catId   = (int)    ($cat['id']   ?? 0);
        $catName = (string) ($cat['name'] ?? 'Other');

        foreach ($cat['products'] ?? [] as $prod) {
            $extId    = (int)    ($prod['id']       ?? 0);
            $title    = (string) ($prod['name']     ?? '');
            $extPrice = (float)  ($prod['price']    ?? 0);
            $stock    = (int)    ($prod['in_stock'] ?? 0);
            $price    = round($extPrice * $markup, 2);

            if (!$extId || !$title) continue;

            $check = $db->prepare("SELECT id FROM acct_market_products WHERE external_id = ? LIMIT 1");
            $check->execute([$extId]);
            $exists = $check->fetch();

            $upsert->execute([
                ':ext_id'    => $extId,
                ':cat_id'    => $catId,
                ':cat_name'  => $catName,
                ':title'     => $title,
                ':ext_price' => $extPrice,
                ':price'     => $price,
                ':stock'     => $stock,
            ]);

            $exists ? $updated++ : $inserted++;
        }
    }

    return ['inserted' => $inserted, 'updated' => $updated];
}

/**
 * Debit user wallet and insert a transaction record.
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
            return ['ok' => false, 'msg' => 'Insufficient wallet balance'];
        }

        $db->prepare("UPDATE users SET balance = balance - ? WHERE id = ?")->execute([$amt, $uid]);
        $db->prepare(
            "INSERT INTO transactions (user_id, type, amount, description, status, created_at)
             VALUES (?, 'social_login', ?, ?, 'completed', NOW())"
        )->execute([$uid, $amt, $desc]);

        $txId = (int) $db->lastInsertId();
        $db->commit();
        return ['ok' => true, 'tx_id' => $txId];

    } catch (Exception $e) {
        if ($db->inTransaction()) $db->rollBack();
        return ['ok' => false, 'msg' => $e->getMessage()];
    }
}

/**
 * Refund user wallet.
 */
function refundWallet(PDO $db, int $uid, float $amt, string $reason): void
{
    try {
        $db->prepare("UPDATE users SET balance = balance + ? WHERE id = ?")->execute([$amt, $uid]);
        $db->prepare(
            "INSERT INTO transactions (user_id, type, amount, description, status, created_at)
             VALUES (?, 'social_login', ?, ?, 'refund', NOW())"
        )->execute([$uid, $amt, 'Auto-refund: ' . $reason]);
    } catch (Exception $e) {
        error_log("[acct_market] refundWallet failed uid=$uid : " . $e->getMessage());
    }
}

// ── Ensure table exists ───────────────────────────────────────────────────────
try {
    $db->exec("CREATE TABLE IF NOT EXISTS acct_market_products (
        id               INT AUTO_INCREMENT PRIMARY KEY,
        external_id      INT NOT NULL UNIQUE,
        category_id      INT DEFAULT 0,
        category_name    VARCHAR(120) DEFAULT '',
        title            VARCHAR(255) NOT NULL,
        external_price   DECIMAL(12,2) DEFAULT 0.00,
        price            DECIMAL(12,2) DEFAULT 0.00,
        stock            INT DEFAULT 0,
        is_active        TINYINT(1) DEFAULT 1,
        last_synced_at   DATETIME DEFAULT NULL,
        created_at       DATETIME DEFAULT CURRENT_TIMESTAMP,
        INDEX idx_active (is_active)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
} catch (Exception $e) {
    error_log('[acct_market] table create: ' . $e->getMessage());
}

// ── Route ─────────────────────────────────────────────────────────────────────
$body   = !empty($_POST) ? $_POST : (json_decode(@file_get_contents('php://input'), true) ?: []);
$action = trim($_GET['action'] ?? $body['action'] ?? '');

// ══════════════════════════════════════════════════════════════════════════════
// ACTION: get_market
// Called by loadSocialMarket() in the dashboard every time the tab is opened.
// Auto-syncs from acctmarketplace.com if DB is empty or data is older than 1 hour.
// ══════════════════════════════════════════════════════════════════════════════
if ($action === 'get_market') {

    // Check if we have any active products and when last synced
    $meta = $db->query(
        "SELECT COUNT(*) AS total, MAX(last_synced_at) AS last_sync
         FROM acct_market_products WHERE is_active = 1"
    )->fetch(PDO::FETCH_ASSOC);

    $total    = (int)($meta['total'] ?? 0);
    $lastSync = $meta['last_sync'] ?? null;
    $ageSeconds = $lastSync ? (time() - strtotime($lastSync)) : PHP_INT_MAX;

    // Auto-sync if: no products at all, OR last sync was more than 1 hour ago
    if ($total === 0 || $ageSeconds > 3600) {
        syncProductsFromAPI($db, $ACCT_BASE_URL, $ACCT_API_KEY, $MARKUP);
    }

    // Read from local DB — include out-of-stock items so they show as "OUT OF STOCK"
    $rows = $db->query("
        SELECT id, external_id, category_id, category_name, title, price, stock
        FROM   acct_market_products
        WHERE  is_active = 1
        ORDER  BY category_name ASC, title ASC
    ")->fetchAll(PDO::FETCH_ASSOC);

    if (empty($rows)) {
        // Still empty after sync — bad API key or unreachable server
        jsonFail('Could not load products from supplier. Please check your API key in acct_market_api.php or try again later.');
    }

    // Return in the shape loadSocialMarket() expects, now including category_name
    $items = array_map(function ($r) {
        return [
            'id'            => (int)   $r['id'],
            'title'         => (string)$r['title'],
            'price'         => (string)$r['price'],
            'stock'         => (int)   $r['stock'],
            'category_name' => (string)$r['category_name'], // e.g. "Facebook Accounts"
        ];
    }, $rows);

    jsonOK($items);
}

// ══════════════════════════════════════════════════════════════════════════════
// ACTION: sync_products
// Force a full resync. Hit manually or from a cron job.
// ══════════════════════════════════════════════════════════════════════════════
if ($action === 'sync_products') {
    $r = syncProductsFromAPI($db, $ACCT_BASE_URL, $ACCT_API_KEY, $MARKUP);
    if ($r === null) {
        jsonFail('Sync failed — could not reach acctmarketplace.com. Check your API key.');
    }
    jsonOK($r, "Sync complete. {$r['inserted']} new products, {$r['updated']} updated.");
}

// ══════════════════════════════════════════════════════════════════════════════
// ACTION: buy
// POST params: category_id (local product id), quantity
// ══════════════════════════════════════════════════════════════════════════════
if ($action === 'buy') {

    $localId  = (int)($body['category_id'] ?? 0);
    $quantity = max(1, (int)($body['quantity'] ?? 1));

    if (!$localId) jsonFail('Invalid product selected.');

    // Load local product
    $stmt = $db->prepare("SELECT * FROM acct_market_products WHERE id = ? AND is_active = 1 LIMIT 1");
    $stmt->execute([$localId]);
    $product = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$product) jsonFail('Product not found or unavailable.');

    // Re-sync stock if data is older than 10 minutes before checking availability
    $syncAge = $product['last_synced_at'] ? (time() - strtotime($product['last_synced_at'])) : PHP_INT_MAX;
    if ($syncAge > 600) {
        syncProductsFromAPI($db, $ACCT_BASE_URL, $ACCT_API_KEY, $MARKUP);
        $stmt->execute([$localId]);
        $product = $stmt->fetch(PDO::FETCH_ASSOC);
    }

    if ((int)$product['stock'] < $quantity) {
        jsonFail('Not enough stock. Only ' . (int)$product['stock'] . ' available.');
    }

    $unitPrice = (float)$product['price'];
    $total     = round($unitPrice * $quantity, 2);
    $extId     = (int)$product['external_id'];

    // 1. Debit user wallet
    $w = debitWallet($db, $userId, $total, $product['title'] . ' × ' . $quantity);
    if (!$w['ok']) jsonFail($w['msg']);

    // 2. Purchase from acctmarketplace.com
    $apiResult = acctApiGet($ACCT_BASE_URL, $ACCT_API_KEY, 'purchase', [
        'product' => $extId,
        'qty'     => $quantity,
    ]);

    // 3a. Success — extract logins and deliver
    if ($apiResult && ($apiResult['status'] ?? '') === 'success') {
        $orderData  = $apiResult['data']  ?? [];
        $apiItems   = $orderData['items'] ?? [];

        $loginLines = [];
        foreach ($apiItems as $item) {
            if (!empty($item['details'])) {
                $loginLines[] = trim($item['details']);
            }
        }

        // Save logins into the transaction description so user can see them in Transactions tab
        if (!empty($loginLines)) {
            $db->prepare("UPDATE transactions SET description = ? WHERE id = ?")
               ->execute([implode("\n", $loginLines), $w['tx_id']]);
        }

        // Decrement local stock counter
        $db->prepare("UPDATE acct_market_products SET stock = GREATEST(stock - ?, 0) WHERE id = ?")
           ->execute([$quantity, $localId]);

        jsonOK([
            'order_id' => $orderData['order_id'] ?? null,
            'logins'   => $loginLines,
            'quantity' => count($loginLines),
            'total'    => $total,
        ], 'Purchase successful! ' . count($loginLines) . ' account(s) delivered.');
    }

    // 3b. Failure — refund the user automatically
    $apiMsg = $apiResult['message'] ?? 'External API error.';
    refundWallet($db, $userId, $total, $apiMsg);
    $db->prepare("UPDATE transactions SET status = 'failed' WHERE id = ?")->execute([$w['tx_id']]);

    jsonFail("Purchase failed: $apiMsg — Your ₦" . number_format($total, 2) . ' has been refunded.');
}

// ══════════════════════════════════════════════════════════════════════════════
// ACTION: check_balance
// ══════════════════════════════════════════════════════════════════════════════
if ($action === 'check_balance') {
    $result = acctApiGet($ACCT_BASE_URL, $ACCT_API_KEY, 'profile');

    if (!$result || ($result['status'] ?? '') !== 'success') {
        jsonFail($result['message'] ?? 'Could not reach acctmarketplace.com');
    }

    $p = $result['data'] ?? [];
    jsonOK([
        'username' => $p['username'] ?? '—',
        'balance'  => $p['balance']  ?? '0.00',
        'currency' => $p['currency'] ?? 'NGN',
    ]);
}

// ── Unknown action ────────────────────────────────────────────────────────────
jsonFail('Unknown action: ' . htmlspecialchars($action));