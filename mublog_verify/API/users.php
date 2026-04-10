<?php
header('Content-Type: application/json');
// Database connection - Update with your credentials
$db = new mysqli('localhost', 'socialma_admin', 'socialmax@admin', 'socialma_mub');

if ($db->connect_error) {
    die(json_encode(['success' => false, 'message' => 'Connection failed']));
}

$action = $_REQUEST['action'] ?? '';

if ($action === 'list') {
    $result = $db->query("SELECT id, username, email, balance FROM users ORDER BY id DESC");
    $users = $result->fetch_all(MYSQLI_ASSOC);
    echo json_encode(['success' => true, 'users' => $users]);
}

if ($action === 'topup') {
    $id = (int)$_POST['id'];
    $amount = (float)$_POST['amount'];
    
    // 1. Update user balance
    $stmt = $db->prepare("UPDATE users SET balance = balance + ? WHERE id = ?");
    $stmt->bind_param("di", $amount, $id);
    
    if($stmt->execute()) {
        // 2. Fetch username to create the transaction log
        $userQuery = $db->query("SELECT username FROM users WHERE id = $id");
        $user = $userQuery->fetch_assoc();
        $username = $user['username'];
        $desc = "Admin Manual Deposit";
        
        // 3. Log into transactions table
        $log = $db->prepare("INSERT INTO transactions (user_id, username, type, amount, description, status) VALUES (?, ?, 'topup', ?, ?, 'completed')");
        $log->bind_param("isds", $id, $username, $amount, $desc);
        $log->execute();
        
        echo json_encode(['success' => true]);
    } else {
        echo json_encode(['success' => false]);
    }
}

if ($action === 'delete') {
    $id = (int)$_POST['id'];
    $stmt = $db->prepare("DELETE FROM users WHERE id = ?");
    $stmt->bind_param("i", $id);
    echo json_encode(['success' => $stmt->execute()]);
}
?>