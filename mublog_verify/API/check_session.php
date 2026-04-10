<?php
session_start();
header('Content-Type: application/json');
$conn = new mysqli("localhost", "socialma_admin", "socialmax@admin", "socialma_mub");

if (!isset($_SESSION['user_id'])) {
    echo json_encode(['logged_in' => false]);
    exit;
}

$user_id = $_SESSION['user_id'];

// Get user info - ADDED id and email fields
$user = $conn->query("SELECT id, username, email, balance FROM users WHERE id = $user_id")->fetch_assoc();

// Get transaction stats
$tx = $conn->query("SELECT COUNT(*) as count FROM transactions WHERE user_id = $user_id")->fetch_assoc();
$spent = $conn->query("SELECT SUM(amount) as total FROM transactions WHERE user_id = $user_id AND type = 'purchase'")->fetch_assoc();

echo json_encode([
    'logged_in' => true,
    'id' => (int)$user['id'],              // ✅ ADDED - Required for payment
    'username' => $user['username'],
    'email' => $user['email'],              // ✅ ADDED - Required for payment
    'balance' => (float)$user['balance'],
    'total_transactions' => (int)$tx['count'],
    'total_spent' => (float)($spent['total'] ?? 0)
]);
?>