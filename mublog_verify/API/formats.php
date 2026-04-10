<?php
header('Content-Type: application/json');

$conn = new mysqli("localhost", "socialma_admin", "socialmax@admin", "socialma_mub");

if ($conn->connect_error) {
    echo json_encode(['success' => false, 'message' => 'Connection failed: ' . $conn->connect_error]);
    exit;
}

$action = $_REQUEST['action'] ?? '';

if ($action === 'list') {
    $result = $conn->query("SELECT id, name, template, price, created_at FROM formats ORDER BY id DESC");
    if (!$result) {
        echo json_encode(['success' => false, 'message' => $conn->error]);
        exit;
    }
    echo json_encode(['success' => true, 'data' => $result->fetch_all(MYSQLI_ASSOC)]);
}

elseif ($action === 'create') {
    $name = trim($_POST['name'] ?? '');
    $template = trim($_POST['template'] ?? '');
    $price = floatval($_POST['price'] ?? 0);
    
    if (empty($name) || empty($template)) {
        echo json_encode(['success' => false, 'message' => 'Name and template are required']);
        exit;
    }
    
    $stmt = $conn->prepare("INSERT INTO formats (name, template, price) VALUES (?, ?, ?)");
    if (!$stmt) {
        echo json_encode(['success' => false, 'message' => 'Prepare failed: ' . $conn->error]);
        exit;
    }
    
    $stmt->bind_param("ssd", $name, $template, $price);
    
    if ($stmt->execute()) {
        echo json_encode(['success' => true, 'message' => 'Format added successfully']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Execute failed: ' . $stmt->error]);
    }
    
    $stmt->close();
}

elseif ($action === 'delete') {
    $id = (int)($_POST['id'] ?? 0);
    
    if ($id <= 0) {
        echo json_encode(['success' => false, 'message' => 'Invalid format ID']);
        exit;
    }
    
    $stmt = $conn->prepare("DELETE FROM formats WHERE id = ?");
    if (!$stmt) {
        echo json_encode(['success' => false, 'message' => 'Prepare failed: ' . $conn->error]);
        exit;
    }
    
    $stmt->bind_param("i", $id);
    
    if ($stmt->execute()) {
        echo json_encode(['success' => true, 'message' => 'Format deleted successfully']);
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