<?php
// Prevent any output before JSON
ob_start();

session_start();

// Set JSON header FIRST
header('Content-Type: application/json');

// Clear any previous output
ob_end_clean();

// Load config from backend folder (correct path)
$config_path = '../BACKEND/config.php';

if (!file_exists($config_path)) {
    echo json_encode(['success' => false, 'message' => 'Config not found at: ' . $config_path]);
    exit;
}

require_once $config_path;

// Check if user is logged in
if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not authenticated']);
    exit;
}

$user_id = $_SESSION['user_id'];

// Get format ID
$format_id = isset($_POST['id']) ? intval($_POST['id']) : 0;

if (!$format_id) {
    echo json_encode(['success' => false, 'message' => 'Invalid format ID']);
    exit;
}

try {
    // Get database connection (PDO) from config
    $pdo = getDB();
    
    // Get format details
    $stmt = $pdo->prepare("SELECT * FROM formats WHERE id = ?");
    $stmt->execute([$format_id]);
    $format = $stmt->fetch();
    
    if (!$format) {
        echo json_encode(['success' => false, 'message' => 'Format not found']);
        exit;
    }
    
    // Get user's current balance
    $stmt = $pdo->prepare("SELECT balance FROM users WHERE id = ?");
    $stmt->execute([$user_id]);
    $user = $stmt->fetch();
    
    if (!$user) {
        echo json_encode(['success' => false, 'message' => 'User not found']);
        exit;
    }
    
    // Check if user has enough balance
    if ($user['balance'] < $format['price']) {
        echo json_encode(['success' => false, 'message' => 'Insufficient balance. You need $' . number_format($format['price'], 2)]);
        exit;
    }
    
    // Check if already purchased
    $stmt = $pdo->prepare("SELECT id FROM user_formats WHERE user_id = ? AND format_id = ?");
    $stmt->execute([$user_id, $format_id]);
    if ($stmt->fetch()) {
        echo json_encode(['success' => false, 'message' => 'You already own this format']);
        exit;
    }
    
    // Start transaction
    $pdo->beginTransaction();
    
    // Deduct balance from user
    $new_balance = $user['balance'] - $format['price'];
    $stmt = $pdo->prepare("UPDATE users SET balance = ? WHERE id = ?");
    $stmt->execute([$new_balance, $user_id]);
    
    // Record the purchase
    $stmt = $pdo->prepare("INSERT INTO user_formats (user_id, format_id, purchased_at) VALUES (?, ?, NOW())");
    $stmt->execute([$user_id, $format_id]);
    
    // Record transaction
    $description = "Purchased format: " . $format['name'];
    $status = "completed";
    $type = "purchase";
    $stmt = $pdo->prepare("INSERT INTO transactions (user_id, type, amount, description, status, created_at) VALUES (?, ?, ?, ?, ?, NOW())");
    $stmt->execute([$user_id, $type, $format['price'], $description, $status]);
    
    // Commit transaction
    $pdo->commit();
    
    echo json_encode([
        'success' => true, 
        'message' => 'Format purchased successfully!',
        'new_balance' => $new_balance
    ]);
    
} catch (PDOException $e) {
    // Rollback on error
    if (isset($pdo)) {
        try {
            $pdo->rollBack();
        } catch (Exception $ex) {
            // Already rolled back
        }
    }
    echo json_encode(['success' => false, 'message' => 'Database error: ' . $e->getMessage()]);
} catch (Exception $e) {
    // Rollback on error
    if (isset($pdo)) {
        try {
            $pdo->rollBack();
        } catch (Exception $ex) {
            // Already rolled back
        }
    }
    echo json_encode(['success' => false, 'message' => 'Error: ' . $e->getMessage()]);
}

exit;
?>