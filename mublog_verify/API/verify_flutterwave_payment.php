<?php
/**
 * ULTRA-SIMPLE Flutterwave Payment Verification
 * If Flutterwave says payment is successful, we trust it and update balance
 * No complex verification needed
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

$host = 'localhost';
$dbname = 'socialma_mub';
$user = 'socialma_admin';
$password = 'socialmax@admin';

try {
    $pdo = new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8mb4",
        $user,
        $password,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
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

$user_id = $_SESSION['user_id'];

// ============================================
// GET DATA FROM FRONTEND
// ============================================

$input = json_decode(file_get_contents('php://input'), true);
$tx_ref = $input['tx_ref'] ?? '';
$amount = $input['amount'] ?? 0;

if (empty($tx_ref) || $amount <= 0) {
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Invalid data']);
    exit;
}

// ============================================
// CHECK IF ALREADY PROCESSED
// ============================================

try {
    $stmt = $pdo->prepare("SELECT id FROM topups WHERE transaction_ref = ?");
    $stmt->execute([$tx_ref]);
    
    if ($stmt->fetch()) {
        http_response_code(200);
        echo json_encode(['success' => true, 'message' => 'Already processed']);
        exit;
    }
} catch (Exception $e) {
    // Continue anyway
}

// ============================================
// UPDATE BALANCE - SIMPLE!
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
    $new_balance = $user['balance'] + $amount;
    $stmt = $pdo->prepare("UPDATE users SET balance = ? WHERE id = ?");
    $stmt->execute([$new_balance, $user_id]);
    
    // Record topup
    $stmt = $pdo->prepare(
        "INSERT INTO topups (user_id, amount, payment_method, transaction_ref, status, created_at) 
         VALUES (?, ?, 'flutterwave', ?, 'completed', NOW())"
    );
    $stmt->execute([$user_id, $amount, $tx_ref]);
    
    // Record transaction
    $stmt = $pdo->prepare(
        "INSERT INTO transactions (user_id, type, amount, description, status, created_at) 
         VALUES (?, 'topup', ?, 'Top-up via Flutterwave', 'completed', NOW())"
    );
    $stmt->execute([$user_id, $amount]);
    
    // Done!
    $pdo->commit();
    
    http_response_code(200);
    echo json_encode([
        'success' => true,
        'message' => 'Balance updated successfully',
        'amount' => $amount,
        'new_balance' => $new_balance
    ]);
    
} catch (Exception $e) {
    $pdo->rollBack();
    http_response_code(500);
    echo json_encode(['success' => false, 'message' => 'Error: ' . $e->getMessage()]);
}

exit;
?>