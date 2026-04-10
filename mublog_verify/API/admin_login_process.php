<?php
/**
 * Admin Login Handler
 * Handles admin authentication
 * Path: api/admin_login_process.php
 */

session_start();

// Correct path to config.php from api/ folder to ../backend/
require_once '../BACKEND/config.php';

// Only accept POST requests
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    jsonResponse(false, 'Invalid request method');
}

// Get and sanitize input
$username = sanitize($_POST['username'] ?? '');
$password = $_POST['password'] ?? '';

// Validation
if (empty($username)) {
    jsonResponse(false, 'Admin username is required');
}

if (empty($password)) {
    jsonResponse(false, 'Password is required');
}

try {
    $db = getDB();
    
    // Fetch admin from database
    $stmt = $db->prepare("
        SELECT id, username, password, email, role 
        FROM admins 
        WHERE username = ?
    ");
    $stmt->execute([$username]);
    $admin = $stmt->fetch();
    
    // Check if admin exists
    if (!$admin) {
        jsonResponse(false, 'Invalid admin credentials');
    }
    
    // Verify password
    if (!password_verify($password, $admin['password'])) {
        jsonResponse(false, 'Invalid admin credentials');
    }
    
    // Update last login
    $stmt = $db->prepare("UPDATE admins SET last_login = NOW() WHERE id = ?");
    $stmt->execute([$admin['id']]);
    
    // Set session variables
    $_SESSION['admin_id'] = $admin['id'];
    $_SESSION['admin_username'] = $admin['username'];
    $_SESSION['admin_role'] = $admin['role'];
    $_SESSION['user_type'] = 'admin';
    $_SESSION['login_time'] = time();
    
    jsonResponse(
        true, 
        'Admin login successful!', 
        [
            'username' => $admin['username'],
            'role' => $admin['role']
        ],
        'admin.php'
    );
    
} catch (PDOException $e) {
    // Log error (in production, use proper logging)
    error_log("Admin login error: " . $e->getMessage());
    jsonResponse(false, 'An error occurred during admin login. Please try again.');
}