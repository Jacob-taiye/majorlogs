<?php
/**
 * Admin Dashboard API
 * Returns statistics for admin dashboard
 */

session_start();
require_once '../BACKEND/config.php';
require_once '../API/auth.php';

header('Content-Type: application/json');

// Check if admin is logged in
checkAdminAuth();

try {
    $db = getDB();
    
    // Get total users count
    $stmt = $db->query("SELECT COUNT(*) as total FROM users");
    $totalUsers = $stmt->fetch()['total'];
    
    // Get active users count
    $stmt = $db->query("SELECT COUNT(*) as total FROM users WHERE status = 'active'");
    $activeUsers = $stmt->fetch()['total'];
    
    // Get total balance across all users
    $stmt = $db->query("SELECT SUM(balance) as total FROM users");
    $totalBalance = $stmt->fetch()['total'] ?? 0;
    
    // Get total transactions
    $stmt = $db->query("SELECT COUNT(*) as total FROM transactions");
    $totalTransactions = $stmt->fetch()['total'];
    
    // Get pending transactions
    $stmt = $db->query("SELECT COUNT(*) as total FROM transactions WHERE status = 'pending'");
    $pendingTransactions = $stmt->fetch()['total'];
    
    // Get recent users (last 7 days)
    $stmt = $db->query("SELECT COUNT(*) as total FROM users WHERE created_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)");
    $recentUsers = $stmt->fetch()['total'];
    
    echo json_encode([
        'success' => true,
        'data' => [
            'total_users' => $totalUsers,
            'active_users' => $activeUsers,
            'total_balance' => number_format($totalBalance, 2),
            'total_transactions' => $totalTransactions,
            'pending_transactions' => $pendingTransactions,
            'recent_users' => $recentUsers
        ]
    ]);
    
} catch (PDOException $e) {
    error_log("Admin dashboard error: " . $e->getMessage());
    echo json_encode([
        'success' => false,
        'message' => 'Error loading dashboard data'
    ]);
}