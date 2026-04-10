<?php
header('Content-Type: application/json');
$conn = new mysqli("localhost", "socialma_admin", "socialmax@admin", "socialma_mub"); // Verify this DB name matches users.php

if ($conn->connect_error) {
    die(json_encode(['success' => false, 'message' => 'DB Error']));
}

// Total Users and Combined Balance from 'users' table
$userStats = $conn->query("SELECT COUNT(*) as count, SUM(balance) as total_bal FROM users")->fetch_assoc();

// Total Transactions count from 'transactions' table
$txCount = $conn->query("SELECT COUNT(*) as count FROM transactions")->fetch_assoc();

// Total Amount Spent from 'transactions' table
$spentStats = $conn->query("SELECT SUM(amount) as total_spent FROM transactions WHERE type = 'purchase'")->fetch_assoc();

echo json_encode([
    'success' => true,
    'data' => [
        'total_users' => $userStats['count'] ?? 0,
        'total_balance' => $userStats['total_bal'] ?? 0,
        'total_transactions' => $txCount['count'] ?? 0,
        'total_spent' => $spentStats['total_spent'] ?? 0
    ]
]);
?>