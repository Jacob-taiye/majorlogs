<?php
/**
 * verify_korapay_payment.php
 * Fixed version - corrected amount handling and added safety checks
 */

ob_start();
session_start();

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    ob_end_clean();
    exit(0);
}

ob_end_clean();

// ============================================
// DATABASE CONNECTION
// ============================================

$host     = 'localhost';
$dbname   = 'socialma_mub';
$dbuser   = 'socialma_admin';
$password = 'socialmax@admin';

try {
    $pdo = new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8mb4",
        $dbuser,
        $password,
        [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]
    );
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['success' => false, 'message' => 'Database error']);
    exit;
}

// ============================================
// VALIDATE SESSION
// ============================================

if (!isset($_SESSION['user_id'])) {
    http_response_code(401);
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$user_id = (int) $_SESSION['user_id'];

// ============================================
// GET DATA FROM FRONTEND
// ============================================

$input     = json_decode(file_get_contents('php://input'), true);
$reference = trim($input['reference'] ?? '');
$amount    = (float) ($input['amount'] ?? 0);

if (empty($reference) || $amount <= 0) {
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Invalid data']);
    exit;
}

// ============================================
// CREATE TABLES IF THEY DON'T EXIST (safety net)
// ============================================

$pdo->exec("
    CREATE TABLE IF NOT EXISTS `topups` (
        `id` int NOT NULL AUTO_INCREMENT,
        `user_id` int NOT NULL,
        `amount` decimal(10,2) NOT NULL,
        `payment_method` varchar(50) DEFAULT NULL,
        `transaction_ref` varchar(255) DEFAULT NULL,
        `status` varchar(50) DEFAULT 'completed',
        `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
        PRIMARY KEY (`id`),
        UNIQUE KEY `transaction_ref` (`transaction_ref`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
");

$pdo->exec("
    CREATE TABLE IF NOT EXISTS `transactions` (
        `id` int NOT NULL AUTO_INCREMENT,
        `user_id` int NOT NULL,
        `type` varchar(50) DEFAULT NULL,
        `amount` decimal(10,2) NOT NULL,
        `description` text,
        `status` varchar(50) DEFAULT 'completed',
        `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
        PRIMARY KEY (`id`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
");

// ============================================
// CHECK IF ALREADY PROCESSED
// ============================================

$stmt = $pdo->prepare("SELECT id FROM topups WHERE transaction_ref = ?");
$stmt->execute([$reference]);
if ($stmt->fetch()) {
    http_response_code(200);
    echo json_encode(['success' => true, 'message' => 'Already processed']);
    exit;
}

// ============================================
// VERIFY WITH KORAPAY API
// ============================================

$SECRET_KEY = '';
$verifyUrl  = "https://api.korapay.com/merchant/api/v1/charges/{$reference}";

$ch = curl_init($verifyUrl);
curl_setopt_array($ch, [
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_TIMEOUT        => 30,
    CURLOPT_HTTPHEADER     => [
        'Authorization: Bearer ' . $SECRET_KEY,
        'Content-Type: application/json',
    ],
]);
$resp  = curl_exec($ch);
$errno = curl_errno($ch);
curl_close($ch);

if ($errno || !$resp) {
    http_response_code(500);
    echo json_encode(['success' => false, 'message' => 'Could not reach Korapay. Contact support. Ref: ' . $reference]);
    exit;
}

$data      = json_decode($resp, true);
$status    = $data['data']['status'] ?? '';
$apiAmount = (float) ($data['data']['amount'] ?? 0);

// FIX: Korapay returns amount in Naira directly — do NOT divide by 100
$amountNaira = $apiAmount;

if ($data['status'] !== true || $status !== 'success') {
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Payment not confirmed by Korapay. Status: ' . $status]);
    exit;
}

// Allow ₦1 tolerance for floating-point differences
if (abs($amountNaira - $amount) > 1) {
    http_response_code(400);
    echo json_encode([
        'success' => false,
        'message' => 'Amount mismatch. Expected ₦' . $amount . ', Korapay returned ₦' . $amountNaira
    ]);
    exit;
}

// ============================================
// UPDATE BALANCE
// ============================================

try {
    $pdo->beginTransaction();

    // Get user
    $stmt = $pdo->prepare("SELECT balance FROM users WHERE id = ?");
    $stmt->execute([$user_id]);
    $user = $stmt->fetch();

    if (!$user) {
        $pdo->rollBack();
        http_response_code(404);
        echo json_encode(['success' => false, 'message' => 'User not found']);
        exit;
    }

    // Update balance
    $new_balance = $user['balance'] + $amountNaira;
    $pdo->prepare("UPDATE users SET balance = ? WHERE id = ?")
        ->execute([$new_balance, $user_id]);

    // Record in topups
    $pdo->prepare(
        "INSERT INTO topups (user_id, amount, payment_method, transaction_ref, status, created_at)
         VALUES (?, ?, 'korapay', ?, 'completed', NOW())"
    )->execute([$user_id, $amountNaira, $reference]);

    // Record in transactions
    $pdo->prepare(
        "INSERT INTO transactions (user_id, type, amount, description, status, created_at)
         VALUES (?, 'topup', ?, ?, 'completed', NOW())"
    )->execute([$user_id, $amountNaira, "Top-up via Korapay | Ref: {$reference}"]);

    $pdo->commit();

    http_response_code(200);
    echo json_encode([
        'success'     => true,
        'message'     => '₦' . number_format($amountNaira, 2) . ' has been added to your balance.',
        'amount'      => $amountNaira,
        'new_balance' => $new_balance,
    ]);

} catch (Exception $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Failed to update balance. Contact support. Ref: ' . $reference,
        'error'   => $e->getMessage()
    ]);
}

exit;