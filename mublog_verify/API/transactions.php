<?php
ob_start();
ini_set('session.cookie_path', '/');
session_start();

header('Content-Type: application/json');

ob_end_clean();

$host = 'localhost';
$dbname = 'socialma_mub';
$user = 'socialma_admin';
$password = 'socialmax@admin';

try {
    $pdo = new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8mb4",
        $user,
        $password,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]
    );
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['success' => false, 'message' => 'Database connection failed']);
    exit;
}

$is_admin = isset($_SESSION['admin_id']) && $_SESSION['user_type'] === 'admin';
$is_user  = isset($_SESSION['user_id']);

if (!$is_admin && !$is_user) {
    http_response_code(401);
    echo json_encode(['success' => false, 'message' => 'Not authenticated']);
    exit;
}

$user_id = $is_user ? $_SESSION['user_id'] : null;
$action  = $_GET['action'] ?? 'list';

// USER - View own transactions
if ($action === 'list') {
    try {
        $stmt = $pdo->prepare(
            "SELECT id, user_id, type, amount, description, status, link, created_at 
             FROM transactions 
             WHERE user_id = ? 
             ORDER BY created_at DESC 
             LIMIT 100"
        );
        $stmt->execute([$user_id]);
        $transactions = $stmt->fetchAll();

        http_response_code(200);
        echo json_encode(['success' => true, 'data' => $transactions]);

    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(['success' => false, 'message' => 'Error fetching transactions: ' . $e->getMessage()]);
    }

// ADMIN - View all transactions from all users
} elseif ($action === 'list_all') {
    try {
        $stmt = $pdo->query(
            "SELECT t.id, t.user_id, u.username, t.type, t.amount, t.description, t.status, t.link, t.created_at 
             FROM transactions t
             JOIN users u ON t.user_id = u.id
             ORDER BY t.created_at DESC
             LIMIT 500"
        );
        $transactions = $stmt->fetchAll();

        http_response_code(200);
        echo json_encode(['success' => true, 'data' => $transactions]);

    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(['success' => false, 'message' => 'Error fetching all transactions: ' . $e->getMessage()]);
    }

// ADMIN - Delete a transaction
} elseif ($action === 'delete') {
    $id = isset($_POST['id']) ? intval($_POST['id']) : 0;

    if (!$id) {
        http_response_code(400);
        echo json_encode(['success' => false, 'message' => 'Invalid transaction ID']);
        exit;
    }

    try {
        $stmt = $pdo->prepare("DELETE FROM transactions WHERE id = ?");
        $stmt->execute([$id]);
        echo json_encode(['success' => true, 'message' => 'Transaction deleted']);

    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(['success' => false, 'message' => 'Delete failed: ' . $e->getMessage()]);
    }

} else {
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Invalid action']);
}

exit;
?>