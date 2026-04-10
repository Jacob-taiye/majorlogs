<?php

session_start();
// This goes UP one level from 'api' and then into 'BACKEND'
require_once '../BACKEND/config.php';
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    jsonResponse(false, 'Invalid request method');
}

// ... rest of your code ...
// Only accept POST requests

// Get and sanitize input
$username = sanitize($_POST['username'] ?? '');
$email = sanitize($_POST['email'] ?? '');
$password = $_POST['password'] ?? '';
$confirm_password = $_POST['confirm_password'] ?? '';

// Validation
$errors = [];

// Validate username
if (empty($username)) {
    $errors[] = 'Username is required';
} elseif (strlen($username) < 3) {
    $errors[] = 'Username must be at least 3 characters';
} elseif (strlen($username) > 50) {
    $errors[] = 'Username must not exceed 50 characters';
} elseif (!preg_match('/^[a-zA-Z0-9_]+$/', $username)) {
    $errors[] = 'Username can only contain letters, numbers, and underscores';
}

// Validate email
if (empty($email)) {
    $errors[] = 'Email is required';
} elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    $errors[] = 'Invalid email format';
}

// Validate password
if (empty($password)) {
    $errors[] = 'Password is required';
} elseif (strlen($password) < PASSWORD_MIN_LENGTH) {
    $errors[] = 'Password must be at least ' . PASSWORD_MIN_LENGTH . ' characters';
}

// Validate password confirmation
if ($password !== $confirm_password) {
    $errors[] = 'Passwords do not match';
}

// If there are validation errors, return them
if (!empty($errors)) {
    jsonResponse(false, implode(', ', $errors));
}

try {
    $db = getDB();
    
    // Check if username already exists
    $stmt = $db->prepare("SELECT id FROM users WHERE username = ?");
    $stmt->execute([$username]);
    if ($stmt->fetch()) {
        jsonResponse(false, 'Username already taken');
    }
    
    // Check if email already exists
    $stmt = $db->prepare("SELECT id FROM users WHERE email = ?");
    $stmt->execute([$email]);
    if ($stmt->fetch()) {
        jsonResponse(false, 'Email already registered');
    }
    
    // Hash password
    $hashed_password = password_hash($password, PASSWORD_DEFAULT);
    
    // Insert new user
    // Update line 76 in signup_process.php
$stmt = $db->prepare("
    INSERT INTO users (username, email, password, created_at, status, balance) 
    VALUES (?, ?, ?, NOW(), 'active', 0.00)
");

$stmt->execute([$username, $email, $hashed_password]);
    
    // Get the new user ID
    $user_id = $db->lastInsertId();
    
    // Set session variables
    $_SESSION['user_id'] = $user_id;
    $_SESSION['username'] = $username;
    $_SESSION['user_type'] = 'user';
    $_SESSION['login_time'] = time();
    
    jsonResponse(
    true, 
    'Account created successfully!', 
    ['username' => $username],
    'dashboard.html' // Change from dashboard.html to admin.html
);
    
} catch (PDOException $e) {
    // Log error (in production, use proper logging)
    error_log("Signup error: " . $e->getMessage());
    jsonResponse(false, 'An error occurred during registration. Please try again.');
}