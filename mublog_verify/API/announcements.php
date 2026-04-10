<?php
header('Content-Type: application/json');
$conn = new mysqli("localhost", "socialma_admin", "socialmax@admin", "socialma_mub");

$action = $_REQUEST['action'] ?? '';

if ($action === 'get') {
    // We only ever need the latest active announcement
    $result = $conn->query("SELECT message FROM announcements WHERE is_active = 1 ORDER BY id DESC LIMIT 1");
    echo json_encode(['success' => true, 'data' => $result->fetch_assoc()]);
}

elseif ($action === 'update') {
    $msg = $_POST['message'];
    // Deactivate old messages first
    $conn->query("UPDATE announcements SET is_active = 0");
    // Insert new one
    $stmt = $conn->prepare("INSERT INTO announcements (message, is_active) VALUES (?, 1)");
    $stmt->bind_param("s", $msg);
    echo json_encode(['success' => $stmt->execute()]);
}

elseif ($action === 'clear') {
    echo json_encode(['success' => $conn->query("UPDATE announcements SET is_active = 0")]);
}
?>