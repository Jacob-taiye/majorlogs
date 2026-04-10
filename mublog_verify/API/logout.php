<?php
/**
 * Logout Handler
 * Destroys session and redirects to appropriate login page
 */

session_start();

$user_type = $_SESSION['user_type'] ?? 'user';

// Destroy all session data
session_unset();
session_destroy();

// Redirect based on user type
if ($user_type === 'admin') {
    header('Location: adminlogin.html?logout=1');
} else {
    header('Location: login.html?logout=1');
}
exit;