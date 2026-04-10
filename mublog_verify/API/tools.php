<?php
// Enable error reporting for debugging
error_reporting(E_ALL);
ini_set('display_errors', 1);

header('Content-Type: application/json');

// DATABASE CREDENTIALS - UPDATE THESE
$host = "localhost";
$user = "socialma_admin"; 
$pass = "socialmax@admin"; 
$dbname = "socialma_mub";

$conn = new mysqli($host, $user, $pass, $dbname);

if ($conn->connect_error) {
    echo json_encode(['success' => false, 'message' => 'Connection failed: ' . $conn->connect_error]);
    exit;
}

$action = $_REQUEST['action'] ?? '';

if ($action === 'list') {
    // ADMIN VIEW - Show all tools without user_id restriction
    $query = "SELECT id, name, price, link, created_at FROM tools ORDER BY id DESC";
    
    $result = $conn->query($query);
    if (!$result) {
        echo json_encode(['success' => false, 'message' => 'Query error: ' . $conn->error]);
        exit;
    }
    
    $tools = $result->fetch_all(MYSQLI_ASSOC);
    echo json_encode(['success' => true, 'data' => $tools]);
}

elseif ($action === 'create') {
    // INPUT VALIDATION
    $name = trim($_POST['name'] ?? '');
    $link = trim($_POST['link'] ?? '');
    $price = floatval($_POST['price'] ?? 0);

    // Validate inputs
    if (empty($name)) {
        echo json_encode(['success' => false, 'message' => 'Tool name is required']);
        exit;
    }
    
    if (empty($link)) {
        echo json_encode(['success' => false, 'message' => 'Download link is required']);
        exit;
    }
    
    if (!filter_var($link, FILTER_VALIDATE_URL)) {
        echo json_encode(['success' => false, 'message' => 'Invalid URL format']);
        exit;
    }
    
    if ($price < 0) {
        echo json_encode(['success' => false, 'message' => 'Price cannot be negative']);
        exit;
    }

    $stmt = $conn->prepare("INSERT INTO tools (name, link, price) VALUES (?, ?, ?)");
    if (!$stmt) {
        echo json_encode(['success' => false, 'message' => 'Prepare failed: ' . $conn->error]);
        exit;
    }
    
    $stmt->bind_param("ssd", $name, $link, $price);
    
    if ($stmt->execute()) {
        echo json_encode(['success' => true, 'message' => 'Tool added successfully', 'id' => $stmt->insert_id]);
    } else {
        echo json_encode(['success' => false, 'message' => 'Execute failed: ' . $stmt->error]);
    }
    
    $stmt->close();
}

elseif ($action === 'delete') {
    $id = (int)($_POST['id'] ?? 0);
    
    if ($id <= 0) {
        echo json_encode(['success' => false, 'message' => 'Invalid tool ID']);
        exit;
    }
    
    $stmt = $conn->prepare("DELETE FROM tools WHERE id = ?");
    if (!$stmt) {
        echo json_encode(['success' => false, 'message' => 'Prepare failed: ' . $conn->error]);
        exit;
    }
    
    $stmt->bind_param("i", $id);
    $success = $stmt->execute();
    
    if ($success) {
        echo json_encode(['success' => true, 'message' => 'Tool deleted successfully']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Delete failed: ' . $stmt->error]);
    }
    
    $stmt->close();
}

else {
    echo json_encode(['success' => false, 'message' => 'Invalid action']);
}

$conn->close();
?>