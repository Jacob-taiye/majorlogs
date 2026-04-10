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

// Get gallery ID
$gallery_id = isset($_POST['id']) ? intval($_POST['id']) : 0;

if (!$gallery_id) {
    echo json_encode(['success' => false, 'message' => 'Invalid gallery ID']);
    exit;
}

try {
    // Get database connection (PDO) from config
    $pdo = getDB();
    
    // Get gallery details - try both table names
    $stmt = $pdo->prepare("SELECT * FROM galleries WHERE id = ?");
    $stmt->execute([$gallery_id]);
    $gallery = $stmt->fetch();
    
    // If not found, try alternate table name
    if (!$gallery) {
        $stmt = $pdo->prepare("SELECT * FROM picture_galleries WHERE id = ?");
        $stmt->execute([$gallery_id]);
        $gallery = $stmt->fetch();
    }
    
    if (!$gallery) {
        echo json_encode(['success' => false, 'message' => 'Gallery not found']);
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
    if ($user['balance'] < $gallery['price']) {
        echo json_encode(['success' => false, 'message' => 'Insufficient balance. You need $' . number_format($gallery['price'], 2)]);
        exit;
    }
    
    // Check if already purchased - try both table names
    $stmt = $pdo->prepare("SELECT id FROM user_galleries WHERE user_id = ? AND gallery_id = ?");
    $stmt->execute([$user_id, $gallery_id]);
    $existing = $stmt->fetch();
    
    
    if ($existing) {
        echo json_encode(['success' => false, 'message' => 'You already own this gallery']);
        exit;
    }
    
    // Start transaction
    $pdo->beginTransaction();
    
    // Deduct balance from user
    $new_balance = $user['balance'] - $gallery['price'];
    $stmt = $pdo->prepare("UPDATE users SET balance = ? WHERE id = ?");
    $stmt->execute([$new_balance, $user_id]);
    
    // Record the purchase - try both table names
   $stmt = $pdo->prepare("INSERT INTO user_galleries (user_id, gallery_id, purchased_at) VALUES (?, ?, NOW())");
$stmt->execute([$user_id, $gallery_id]);
    
    // Record transaction
    $gallery_title = isset($gallery['title']) ? $gallery['title'] : (isset($gallery['name']) ? $gallery['name'] : 'Gallery');
    $description = "Purchased gallery: " . $gallery_title;
    $status = "completed";
    $type = "purchase";
    $gallery_link = $gallery['link'] ?? null;
$stmt = $pdo->prepare("INSERT INTO transactions (user_id, type, amount, description, status, link, created_at) VALUES (?, ?, ?, ?, ?, ?, NOW())");
$stmt->execute([$user_id, $type, $gallery['price'], $description, $status, $gallery_link]);
    
    // Commit transaction
    $pdo->commit();
    
    echo json_encode([
    'success' => true, 
    'message' => 'Gallery purchased successfully!',
    'new_balance' => $new_balance,
    'link' => $gallery['link'] ?? null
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