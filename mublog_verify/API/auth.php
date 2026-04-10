<?php
/**
 * Session Authentication Checker
 * Protects pages from unauthorized access
 */

session_start();
require_once '../backend/config.php';

/**
 * Check if user is logged in
 */
function checkUserAuth() {
    if (!isset($_SESSION['user_id']) || $_SESSION['user_type'] !== 'user') {
        header('Location: login.html');
        exit;
    }
    
    // Check session timeout
    if (isset($_SESSION['login_time'])) {
        $elapsed = time() - $_SESSION['login_time'];
        if ($elapsed > SESSION_LIFETIME) {
            session_destroy();
            header('Location: login.html?timeout=1');
            exit;
        }
    }
    
    return true;
}

/**
 * Check if admin is logged in
 */
function checkAdminAuth() {
    if (!isset($_SESSION['admin_id']) || $_SESSION['user_type'] !== 'admin') {
        header('Location: adminlogin.html');
        exit;
    }
    
    // Check session timeout
    if (isset($_SESSION['login_time'])) {
        $elapsed = time() - $_SESSION['login_time'];
        if ($elapsed > SESSION_LIFETIME) {
            session_destroy();
            header('Location: adminlogin.html?timeout=1');
            exit;
        }
    }
    
    return true;
}

/**
 * Get current user data
 */
function getCurrentUser() {
    if (!isset($_SESSION['user_id'])) {
        return null;
    }
    
    try {
        $db = getDB();
        $stmt = $db->prepare("
            SELECT id, username, email, balance, status, created_at 
            FROM users 
            WHERE id = ?
        ");
        $stmt->execute([$_SESSION['user_id']]);
        return $stmt->fetch();
    } catch (PDOException $e) {
        error_log("Get user error: " . $e->getMessage());
        return null;
    }
}

/**
 * Get current admin data
 */
function getCurrentAdmin() {
    if (!isset($_SESSION['admin_id'])) {
        return null;
    }
    
    try {
        $db = getDB();
        $stmt = $db->prepare("
            SELECT id, username, email, role, created_at 
            FROM admins 
            WHERE id = ?
        ");
        $stmt->execute([$_SESSION['admin_id']]);
        return $stmt->fetch();
    } catch (PDOException $e) {
        error_log("Get admin error: " . $e->getMessage());
        return null;
    }
}

/**
 * Logout user
 */
function logout() {
    session_destroy();
    header('Location: login.html');
    exit;
}

/**
 * Logout admin
 */
function adminLogout() {
    session_destroy();
    header('Location: adminlogin.html');
    exit;
}