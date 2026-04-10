<?php
header('Content-Type: application/json');
$conn = new mysqli("localhost", "socialma_admin", "socialmax@admin", "socialma_mub");

if ($conn->connect_error) {
    echo json_encode(['success' => false, 'message' => 'Connection failed: ' . $conn->connect_error]);
    exit;
}

$action = $_REQUEST['action'] ?? '';

if ($action === 'get_structure') {
    $tables = $conn->query("SELECT id, title, price FROM social_categories ORDER BY id DESC");
    
    if (!$tables) {
        echo json_encode(['success' => false, 'message' => $conn->error]);
        exit;
    }
    
    $output = [];
    while($row = $tables->fetch_assoc()) {
        $catId = (int)$row['id'];
        
        // Get columns using prepared statement
        $stmt = $conn->prepare("SELECT column_name FROM social_columns WHERE category_id = ? ORDER BY id");
        $stmt->bind_param("i", $catId);
        $stmt->execute();
        $colsResult = $stmt->get_result();
        
        $cols = [];
        while($c = $colsResult->fetch_assoc()) {
            $cols[] = $c['column_name'];
        }
        $stmt->close();
        
        // Get rows using prepared statement
        $stmt = $conn->prepare("SELECT id, data_json FROM social_logins WHERE category_id = ? ORDER BY id DESC");
        $stmt->bind_param("i", $catId);
        $stmt->execute();
        $rowsResult = $stmt->get_result();
        
        $rows = [];
        while($r = $rowsResult->fetch_assoc()) {
            $rows[] = [
                'id' => (int)$r['id'], 
                'data' => json_decode($r['data_json'], true)
            ];
        }
        $stmt->close();
        
        $row['columns'] = $cols;
        $row['rows'] = $rows;
        $output[] = $row;
    }
    echo json_encode(['success' => true, 'data' => $output]);
}

elseif ($action === 'create_table') {
    $title = trim($_POST['title'] ?? '');
    $columnsInput = trim($_POST['columns'] ?? '');
    $price = floatval($_POST['price'] ?? 0);
    
    if (empty($title)) {
        echo json_encode(['success' => false, 'message' => 'Title is required']);
        exit;
    }
    
    if (empty($columnsInput)) {
        echo json_encode(['success' => false, 'message' => 'At least one column is required']);
        exit;
    }
    
    // Parse columns
    $columns = array_filter(array_map('trim', explode(',', $columnsInput)));
    
    if (empty($columns)) {
        echo json_encode(['success' => false, 'message' => 'Invalid column format']);
        exit;
    }
    
    // Insert category with price
    $stmt = $conn->prepare("INSERT INTO social_categories (title, price) VALUES (?, ?)");
    
    if (!$stmt) {
        echo json_encode(['success' => false, 'message' => 'Prepare failed: ' . $conn->error]);
        exit;
    }
    
    $stmt->bind_param("sd", $title, $price);
    
    if (!$stmt->execute()) {
        echo json_encode(['success' => false, 'message' => 'Failed to create category: ' . $stmt->error]);
        exit;
    }
    
    $catId = $conn->insert_id;
    $stmt->close();
    
    // Insert columns
    $stmt = $conn->prepare("INSERT INTO social_columns (category_id, column_name) VALUES (?, ?)");
    
    if (!$stmt) {
        echo json_encode(['success' => false, 'message' => 'Prepare failed: ' . $conn->error]);
        exit;
    }
    
    $stmt->bind_param("is", $catId, $colName);
    
    foreach($columns as $colName) {
        if (!$stmt->execute()) {
            echo json_encode(['success' => false, 'message' => 'Failed to create columns: ' . $stmt->error]);
            exit;
        }
    }
    
    $stmt->close();
    echo json_encode(['success' => true, 'message' => 'Category created successfully']);
}

elseif ($action === 'add_row') {
    $catId = (int)($_POST['category_id'] ?? 0);
    $data = $_POST['data'] ?? '';
    
    if ($catId <= 0) {
        echo json_encode(['success' => false, 'message' => 'Invalid category ID']);
        exit;
    }
    
    if (empty($data)) {
        echo json_encode(['success' => false, 'message' => 'Data is required']);
        exit;
    }
    
    $stmt = $conn->prepare("INSERT INTO social_logins (category_id, data_json) VALUES (?, ?)");
    
    if (!$stmt) {
        echo json_encode(['success' => false, 'message' => 'Prepare failed: ' . $conn->error]);
        exit;
    }
    
    $stmt->bind_param("is", $catId, $data);
    
    if ($stmt->execute()) {
        echo json_encode(['success' => true, 'message' => 'Row added successfully']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Execute failed: ' . $stmt->error]);
    }
    
    $stmt->close();
}

elseif ($action === 'delete_category') {
    $id = (int)($_POST['id'] ?? 0);
    
    if ($id <= 0) {
        echo json_encode(['success' => false, 'message' => 'Invalid category ID']);
        exit;
    }
    
    // Delete all logins for this category first
    $stmt = $conn->prepare("DELETE FROM social_logins WHERE category_id = ?");
    if ($stmt) {
        $stmt->bind_param("i", $id);
        $stmt->execute();
        $stmt->close();
    }
    
    // Delete all columns for this category
    $stmt = $conn->prepare("DELETE FROM social_columns WHERE category_id = ?");
    if ($stmt) {
        $stmt->bind_param("i", $id);
        $stmt->execute();
        $stmt->close();
    }
    
    // Delete the category
    $stmt = $conn->prepare("DELETE FROM social_categories WHERE id = ?");
    
    if (!$stmt) {
        echo json_encode(['success' => false, 'message' => 'Prepare failed: ' . $conn->error]);
        exit;
    }
    
    $stmt->bind_param("i", $id);
    
    if ($stmt->execute()) {
        echo json_encode(['success' => true, 'message' => 'Category deleted successfully']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Delete failed: ' . $stmt->error]);
    }
    
    $stmt->close();
}

elseif ($action === 'delete_row') {
    $id = (int)($_POST['id'] ?? 0);

    if ($id <= 0) {
        echo json_encode(['success' => false, 'message' => 'Invalid row ID']);
        exit;
    }

    $stmt = $conn->prepare("DELETE FROM social_logins WHERE id = ?");
    $stmt->bind_param("i", $id);

    if ($stmt->execute()) {
        echo json_encode(['success' => true, 'message' => 'Row deleted successfully']);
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