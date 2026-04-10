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

// Get tool ID
$tool_id = isset($_POST['id']) ? intval($_POST['id']) : 0;

if (!$tool_id) {
    echo json_encode(['success' => false, 'message' => 'Invalid tool ID']);
    exit;
}

try {
    // Get database connection (PDO) from config
    $pdo = getDB();
    
    // Get tool details
    $stmt = $pdo->prepare("SELECT * FROM tools WHERE id = ?");
    $stmt->execute([$tool_id]);
    $tool = $stmt->fetch();
    
    if (!$tool) {
        echo json_encode(['success' => false, 'message' => 'Tool not found']);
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
    if ($user['balance'] < $tool['price']) {
        echo json_encode(['success' => false, 'message' => 'Insufficient balance. You need $' . number_format($tool['price'], 2)]);
        exit;
    }
    
    // Check if already purchased
    $stmt = $pdo->prepare("SELECT id FROM user_tools WHERE user_id = ? AND tool_id = ?");
    $stmt->execute([$user_id, $tool_id]);
    if ($stmt->fetch()) {
        echo json_encode(['success' => false, 'message' => 'You already own this tool']);
        exit;
    }
    
    // Start transaction
    $pdo->beginTransaction();
    
    // Deduct balance from user
    $new_balance = $user['balance'] - $tool['price'];
    $stmt = $pdo->prepare("UPDATE users SET balance = ? WHERE id = ?");
    $stmt->execute([$new_balance, $user_id]);
    
    // Record the purchase
    $stmt = $pdo->prepare("INSERT INTO user_tools (user_id, tool_id, purchased_at) VALUES (?, ?, NOW())");
    $stmt->execute([$user_id, $tool_id]);
    
    // Record transaction
    $description = "Purchased tool: " . $tool['name'];
    $status = "completed";
    $type = "purchase";
    $tool_link = $tool['link'] ?? null;
$stmt = $pdo->prepare("INSERT INTO transactions (user_id, type, amount, description, status, link, created_at) VALUES (?, ?, ?, ?, ?, ?, NOW())");
$stmt->execute([$user_id, $type, $tool['price'], $description, $status, $tool_link]);
    
    // Commit transaction
    $pdo->commit();
    
    echo json_encode([
        'success' => true, 
        'message' => 'Tool purchased successfully!',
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