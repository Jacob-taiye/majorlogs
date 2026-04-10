<?php
/**
 * User Login Handler
 * Handles user authentication
 */

session_start();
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
    jsonResponse(false, 'Username is required');
}

if (empty($password)) {
    jsonResponse(false, 'Password is required');
}

try {
    $db = getDB();
    
    // Fetch user from database
    $stmt = $db->prepare("
        SELECT id, username, email, password, status, balance 
        FROM users 
        WHERE username = ? OR email = ?
    ");
    $stmt->execute([$username, $username]);
    $user = $stmt->fetch();
    
    // Check if user exists
    if (!$user) {
        jsonResponse(false, 'Invalid username or password');
    }
    
    // Check if account is active
    if ($user['status'] !== 'active') {
        jsonResponse(false, 'Your account is ' . $user['status'] . '. Please contact support.');
    }
    
    // Verify password
    if (!password_verify($password, $user['password'])) {
        jsonResponse(false, 'Invalid username or password');
    }
    
    // Update last login
    $stmt = $db->prepare("UPDATE users SET last_login = NOW() WHERE id = ?");
    $stmt->execute([$user['id']]);
    
    // Set session variables
    $_SESSION['user_id'] = $user['id'];
    $_SESSION['username'] = $user['username'];
    $_SESSION['email'] = $user['email'];
    $_SESSION['balance'] = $user['balance'];
    $_SESSION['user_type'] = 'user';
    $_SESSION['login_time'] = time();
    
    $_SESSION['username'] = $user['username'];
    $_SESSION['balance']  = $user['balance'];


    jsonResponse(
        true, 
        'Login successful!', 
        [
            'username' => $user['username'],
            'balance' => $user['balance']
        ],
        'dashboard.html'
    );
    
} catch (PDOException $e) {
    // Log error (in production, use proper logging)
    error_log("Login error: " . $e->getMessage());
    jsonResponse(false, 'An error occurred during login. Please try again.');
}