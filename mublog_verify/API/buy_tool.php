<?php
session_start();
header('Content-Type: application/json');
$conn = new mysqli("localhost", "socialma_admin", "socialmax@admin", "socialma_mub");

if (!isset($_SESSION['user_id'])) {
    die(json_encode(['success' => false, 'message' => 'Not logged in']));
}

$user_id = $_SESSION['user_id'];
$tool_id = (int)$_POST['tool_id'];

// 1. Get tool details
$tool = $conn->query("SELECT price, name FROM tools WHERE id = $tool_id")->fetch_assoc();
$price = $tool['price'];

// 2. Check user balance
$user = $conn->query("SELECT balance, username FROM users WHERE id = $user_id")->fetch_assoc();

if ($user['balance'] < $price) {
    die(json_encode(['success' => false, 'message' => 'Insufficient balance']));
}

// 3. Process Transaction
$conn->begin_transaction();
try {
    // Deduct money
    $conn->query("UPDATE users SET balance = balance - $price WHERE id = $user_id");
    
    // Register purchase
    $stmt = $conn->prepare("INSERT INTO tool_purchases (user_id, tool_id) VALUES (?, ?)");
    $stmt->bind_param("ii", $user_id, $tool_id);
    $stmt->execute();
    
    // Log in global transactions table
    $desc = "Purchased Tool: " . $tool['name'];
    $log = $conn->prepare("INSERT INTO transactions (user_id, username, type, amount, description, status) VALUES (?, ?, 'purchase', ?, ?, 'completed')");
    $log->bind_param("isds", $user_id, $user['username'], $price, $desc);
    $log->execute();

    $conn->commit();
    echo json_encode(['success' => true]);
} catch (Exception $e) {
    $conn->rollback();
    echo json_encode(['success' => false, 'message' => 'Transaction failed']);
}
?>