<?php
/**
 * API/boosting.php
 * Social Boosting via ReallySimpleSocial API
 * Place this file in your API/ folder (same level as verify_korapay_payment.php)
 */

ob_start();
session_start();

set_exception_handler(function (Throwable $e): void {
    ob_clean();
    header('Content-Type: application/json');
    echo json_encode(['success' => false, 'message' => 'Server error: ' . $e->getMessage()]);
    exit;
});

require_once '../BACKEND/config.php';

// ── Auth ──────────────────────────────────────────────────────────────────────
try { $db = getDB(); } catch (Throwable $e) {
    ob_clean(); header('Content-Type: application/json');
    echo json_encode(['success' => false, 'message' => 'Database connection failed.']); exit;
}

if (empty($_SESSION['user_id'])) {
    ob_clean(); header('Content-Type: application/json');
    echo json_encode(['success' => false, 'message' => 'Not logged in.']); exit;
}

$userId = (int) $_SESSION['user_id'];

// ── Config ────────────────────────────────────────────────────────────────────
$API_KEY = defined('BOOST_API_KEY')  ? BOOST_API_KEY  : '';
if (defined('SMM_API_KEY') && SMM_API_KEY) $API_KEY = SMM_API_KEY; // SMM_API_KEY takes priority
$API_URL = 'https://reallysimplesocial.com/api/v2';
$MARKUP  = defined('BOOST_MARKUP')  ? (float) BOOST_MARKUP  : 1.7;
if (defined('SMM_MARKUP'))  $MARKUP = (float) SMM_MARKUP;

header('Content-Type: application/json');

$action = trim($_GET['action'] ?? 'get-services');

// ── Helper: cURL POST to ReallySimpleSocial ───────────────────────────────────
function callSMM(string $key, string $url, array $params): ?array {
    $params['key'] = $key;
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST           => true,
        CURLOPT_POSTFIELDS     => http_build_query($params),
        CURLOPT_TIMEOUT        => 20,
        CURLOPT_SSL_VERIFYPEER => true,
        CURLOPT_USERAGENT      => 'SocialMax/1.0',
    ]);
    $res  = curl_exec($ch);
    $err  = curl_error($ch);
    curl_close($ch);
    if ($err || !$res) return null;
    return json_decode($res, true) ?? null;
}

// ── GET SERVICES ──────────────────────────────────────────────────────────────
if ($action === 'get-services') {
    if ($API_KEY) {
        $raw = callSMM($API_KEY, $API_URL, ['action' => 'services']);
        if (is_array($raw) && count($raw) > 0 && !isset($raw['error'])) {
            $grouped = [];
            foreach ($raw as $svc) {
                $cat     = $svc['category'] ?? 'Other';
                $rateRaw = (float)($svc['rate'] ?? 0);
                // rate from API is USD per 1000 — convert to NGN using markup
                // If your API returns NGN already, remove the 1600 multiplier
                $rateNgn = (int) ceil($rateRaw * $MARKUP); // ~₦1600/$1
                $grouped[$cat][] = [
                    'service'  => (int) $svc['service'],
                    'name'     => $svc['name']   ?? '',
                    'type'     => $svc['type']   ?? 'Default',
                    'rate_ngn' => $rateNgn,
                    'min'      => (int)($svc['min'] ?? 1),
                    'max'      => (int)($svc['max'] ?? 1),
                    'refill'   => (bool)($svc['refill'] ?? false),
                    'cancel'   => (bool)($svc['cancel'] ?? false),
                ];
            }
            ob_clean();
            echo json_encode(['success' => true, 'data' => [
                'services' => $grouped,
                'source'   => 'live',
                'count'    => count($raw),
            ]]);
            exit;
        }
    }

    // Demo fallback (shown when no API key configured)
    ob_clean();
    echo json_encode(['success' => true, 'data' => ['source' => 'demo', 'services' => [
        'Instagram' => [
            ['service'=>908,'name'=>'Instagram Followers | 99 Day Refill','type'=>'Default','rate_ngn'=>1050,'min'=>10,'max'=>200000,'refill'=>true,'cancel'=>true],
            ['service'=>2,  'name'=>'Instagram Likes',                    'type'=>'Default','rate_ngn'=>224, 'min'=>50,'max'=>100000,'refill'=>false,'cancel'=>false],
            ['service'=>3,  'name'=>'Instagram Views',                    'type'=>'Default','rate_ngn'=>134, 'min'=>500,'max'=>500000,'refill'=>false,'cancel'=>false],
        ],
        'TikTok' => [
            ['service'=>6,'name'=>'TikTok Followers','type'=>'Default','rate_ngn'=>329,'min'=>100,'max'=>50000,'refill'=>false,'cancel'=>false],
            ['service'=>7,'name'=>'TikTok Likes',    'type'=>'Default','rate_ngn'=>194,'min'=>100,'max'=>200000,'refill'=>false,'cancel'=>false],
            ['service'=>8,'name'=>'TikTok Views',    'type'=>'Default','rate_ngn'=>104,'min'=>1000,'max'=>1000000,'refill'=>false,'cancel'=>false],
        ],
        'Facebook' => [
            ['service'=>4,'name'=>'Facebook Page Likes','type'=>'Default','rate_ngn'=>374,'min'=>100,'max'=>50000,'refill'=>true,'cancel'=>false],
            ['service'=>5,'name'=>'Facebook Post Likes','type'=>'Default','rate_ngn'=>269,'min'=>50,'max'=>100000,'refill'=>false,'cancel'=>false],
        ],
        'YouTube' => [
            ['service'=>9, 'name'=>'YouTube Views',      'type'=>'Default','rate_ngn'=>269,'min'=>500,'max'=>500000,'refill'=>false,'cancel'=>false],
            ['service'=>10,'name'=>'YouTube Subscribers','type'=>'Default','rate_ngn'=>524,'min'=>100,'max'=>20000,'refill'=>false,'cancel'=>false],
        ],
    ]]]);
    exit;
}

// ── PLACE ORDER ───────────────────────────────────────────────────────────────
if ($action === 'place-order') {
    $raw       = file_get_contents('php://input');
    $body      = $raw ? (json_decode($raw, true) ?? []) : $_POST;
    $serviceId = (int)($body['service_id'] ?? 0);
    $link      = trim($body['link']        ?? '');
    $quantity  = (int)($body['quantity']   ?? 0);
    $rateNgn   = (float)($body['rate']     ?? 0);

    if (!$serviceId)   { ob_clean(); echo json_encode(['success'=>false,'message'=>'Please select a service.']); exit; }
    if (!$link)        { ob_clean(); echo json_encode(['success'=>false,'message'=>'Please enter a link.']); exit; }
    if ($quantity < 1) { ob_clean(); echo json_encode(['success'=>false,'message'=>'Please enter a valid quantity.']); exit; }
    if ($rateNgn <= 0) { ob_clean(); echo json_encode(['success'=>false,'message'=>'Invalid rate. Reselect the service.']); exit; }

    $totalCost = (int) ceil(($rateNgn / 1000) * $quantity);
    if ($totalCost < 1) { ob_clean(); echo json_encode(['success'=>false,'message'=>'Order amount too small.']); exit; }

    // ── Check wallet balance ──
    $balRow = $db->prepare("SELECT balance FROM users WHERE id = ?");
    $balRow->execute([$userId]);
    $user = $balRow->fetch(PDO::FETCH_ASSOC);
    if (!$user || (float)$user['balance'] < $totalCost) {
        ob_clean();
        echo json_encode(['success'=>false,'message'=>'Insufficient wallet balance. Please top up.']);
        exit;
    }

    // ── Debit wallet ──
    try {
        $db->beginTransaction();
        $db->prepare("UPDATE users SET balance = balance - ? WHERE id = ? AND balance >= ?")
           ->execute([$totalCost, $userId, $totalCost]);
        $db->prepare("INSERT INTO transactions (user_id, type, amount, description, status, created_at)
                      VALUES (?, 'purchase', ?, ?, 'Pending', NOW())")
           ->execute([$userId, $totalCost, "Boost order: service #$serviceId — $quantity units"]);
        $db->commit();
    } catch (Exception $e) {
        if ($db->inTransaction()) $db->rollBack();
        ob_clean(); echo json_encode(['success'=>false,'message'=>'Failed to debit wallet. Try again.']); exit;
    }

    // ── Place on live API ──
    if ($API_KEY) {
        $order = callSMM($API_KEY, $API_URL, [
            'action'   => 'add',
            'service'  => $serviceId,
            'link'     => $link,
            'quantity' => $quantity,
        ]);

        if (isset($order['order'])) {
            // Update transaction description with real order ID
            $db->prepare("UPDATE transactions SET status='In progress', description=? WHERE user_id=? AND description LIKE ? ORDER BY created_at DESC LIMIT 1")
               ->execute(["Boost order #".$order['order'].": service #$serviceId — $quantity units", $userId, "%service #$serviceId%"]);

            ob_clean();
            echo json_encode(['success'=>true,'message'=>'Order placed! Delivery starts shortly.','data'=>[
                'order_id' => (int) $order['order'],
                'amount'   => $totalCost,
                'quantity' => $quantity,
            ]]);
            exit;
        }

        // API rejected — refund
        $errMsg = $order['error'] ?? 'API rejected the order';
        $db->prepare("UPDATE users SET balance = balance + ? WHERE id = ?")->execute([$totalCost, $userId]);
        $db->prepare("INSERT INTO transactions (user_id, type, amount, description, status, created_at)
                      VALUES (?, 'topup', ?, ?, 'completed', NOW())")
           ->execute([$userId, $totalCost, "Auto-refund: $errMsg"]);

        ob_clean();
        echo json_encode(['success'=>false,'message'=> $errMsg . ' — You have been refunded ₦' . $totalCost]);
        exit;
    }

    // Demo mode (no API key)
    ob_clean();
    echo json_encode(['success'=>true,'message'=>'Demo: Order received! Add your API key in config.php for live delivery.','data'=>[
        'order_id' => 'DEMO-' . time(),
        'amount'   => $totalCost,
        'quantity' => $quantity,
    ]]);
    exit;
}

// ── CHECK ORDER STATUS ────────────────────────────────────────────────────────
if ($action === 'check-order') {
    $orderId = (int)($_GET['order_id'] ?? 0);
    if (!$orderId) { ob_clean(); echo json_encode(['success'=>false,'message'=>'Order ID required.']); exit; }
    if (!$API_KEY) { ob_clean(); echo json_encode(['success'=>true,'data'=>['status'=>'Demo','remains'=>0,'start_count'=>0]]); exit; }

    $status = callSMM($API_KEY, $API_URL, ['action' => 'status', 'order' => $orderId]);
    ob_clean();
    echo json_encode(['success'=>true,'data'=>[
        'status'      => $status['status']      ?? 'Unknown',
        'remains'     => (int)($status['remains']     ?? 0),
        'start_count' => (int)($status['start_count'] ?? 0),
        'charge'      => $status['charge']      ?? '0',
    ]]);
    exit;
}

// ── REQUEST REFILL ────────────────────────────────────────────────────────────
if ($action === 'refill') {
    $raw    = file_get_contents('php://input');
    $body   = $raw ? (json_decode($raw, true) ?? []) : $_POST;
    $orderId = (int)($body['order_id'] ?? 0);
    if (!$orderId || !$API_KEY) { ob_clean(); echo json_encode(['success'=>false,'message'=>'Missing order ID or API key.']); exit; }

    $result = callSMM($API_KEY, $API_URL, ['action' => 'refill', 'order' => $orderId]);
    ob_clean();
    if (isset($result['refill'])) {
        echo json_encode(['success'=>true,'message'=>'Refill requested.','data'=>['refill_id'=>$result['refill']]]);
    } else {
        echo json_encode(['success'=>false,'message'=>$result['error']??'Refill failed.']);
    }
    exit;
}

// ── API BALANCE ───────────────────────────────────────────────────────────────
if ($action === 'balance') {
    if (!$API_KEY) { ob_clean(); echo json_encode(['success'=>true,'data'=>['balance'=>0,'currency'=>'NGN']]); exit; }
    $bal = callSMM($API_KEY, $API_URL, ['action' => 'balance']);
    ob_clean();
    echo json_encode(['success'=>true,'data'=>[
        'balance'  => (float)($bal['balance']  ?? 0),
        'currency' => $bal['currency'] ?? 'USD',
    ]]);
    exit;
}

ob_clean();
echo json_encode(['success'=>false,'message'=>'Unknown action.']);
exit;