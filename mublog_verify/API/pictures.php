<?php
session_start();
header('Content-Type: application/json');

$conn = new mysqli("localhost", "socialma_admin", "socialmax@admin", "socialma_mub");

if ($conn->connect_error) {
    echo json_encode(['success' => false, 'message' => 'Connection failed: ' . $conn->connect_error]);
    exit;
}

$action = $_REQUEST['action'] ?? '';
$uploadDir = '../uploads/gallery/';

if (!is_dir($uploadDir)) {
    mkdir($uploadDir, 0777, true);
}

// UPLOAD
if ($action === 'upload') {
    $title      = trim($_POST['title'] ?? '');
    $price      = floatval($_POST['price'] ?? 0);
    $link       = trim($_POST['link'] ?? '');
    $imageNames = [];

    if (empty($title)) {
        echo json_encode(['success' => false, 'message' => 'Gallery title is required']);
        exit;
    }

    if (!isset($_FILES['images']) || empty($_FILES['images']['tmp_name'][0])) {
        echo json_encode(['success' => false, 'message' => 'No images selected']);
        exit;
    }

    foreach ($_FILES['images']['tmp_name'] as $key => $tmpName) {
        if (empty($tmpName)) continue;
        $newName = time() . "_" . basename($_FILES['images']['name'][$key]);
        if (move_uploaded_file($tmpName, $uploadDir . $newName)) {
            $imageNames[] = $newName;
        }
    }

    if (empty($imageNames)) {
        echo json_encode(['success' => false, 'message' => 'Failed to upload images']);
        exit;
    }

    $imagesJson = json_encode($imageNames);
    $title_esc  = $conn->real_escape_string($title);
    $images_esc = $conn->real_escape_string($imagesJson);
    $link_esc   = $conn->real_escape_string($link);
    $link_sql   = ($link !== '') ? "'$link_esc'" : "NULL";

    $sql = "INSERT INTO galleries (title, images, price, link) VALUES ('$title_esc', '$images_esc', $price, $link_sql)";

    if ($conn->query($sql)) {
        echo json_encode(['success' => true, 'message' => 'Gallery uploaded successfully']);
    } else {
        echo json_encode(['success' => false, 'message' => 'Insert failed: ' . $conn->error]);
    }
}

// LIST
elseif ($action === 'list') {
    $user_id = $_SESSION['user_id'] ?? 0;
    $result  = $conn->query("SELECT id, title, images, price, link, created_at FROM galleries ORDER BY id DESC");

    if (!$result) {
        echo json_encode(['success' => false, 'message' => $conn->error]);
        exit;
    }

    $data = [];
    while ($row = $result->fetch_assoc()) {
        $row['images']       = json_decode($row['images'], true);
        $row['is_purchased'] = 0;

        if ($user_id) {
            $check = $conn->prepare("SELECT id FROM user_galleries WHERE user_id = ? AND gallery_id = ?");
            $check->bind_param("ii", $user_id, $row['id']);
            $check->execute();
            $check->store_result();

            if ($check->num_rows > 0) {
                $row['is_purchased'] = 1;
            } else {
                $row['link'] = null;
            }
            $check->close();
        } else {
            $row['link'] = null;
        }

        $data[] = $row;
    }

    echo json_encode(['success' => true, 'data' => $data]);
}

// DELETE
elseif ($action === 'delete') {
    $id = (int)($_POST['id'] ?? 0);

    if ($id <= 0) {
        echo json_encode(['success' => false, 'message' => 'Invalid gallery ID']);
        exit;
    }

    $stmt = $conn->prepare("DELETE FROM galleries WHERE id = ?");

    if (!$stmt) {
        echo json_encode(['success' => false, 'message' => 'Prepare failed: ' . $conn->error]);
        exit;
    }

    $stmt->bind_param("i", $id);

    if ($stmt->execute()) {
        echo json_encode(['success' => true, 'message' => 'Gallery deleted successfully']);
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