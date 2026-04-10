<?php
session_start();
header('Content-Type: application/json');

$conn = new mysqli("localhost", "socialma_admin", "socialmax@admin", "socialma_mub");
if ($conn->connect_error) {
    die(json_encode(['success' => false, 'message' => 'Connection failed']));
}

$user_id = $_SESSION['user_id'] ?? 0;
$action = $_REQUEST['action'] ?? '';

if ($action === 'get_market') {
    // We count rows in social_logins to see what is available
    $query = "SELECT c.id, c.title, c.price, 
              (SELECT COUNT(*) FROM social_logins l WHERE l.category_id = c.id) as stock
              FROM social_categories c ORDER BY c.id DESC";
    $result = $conn->query($query);
    echo json_encode(['success' => true, 'data' => $result->fetch_all(MYSQLI_ASSOC)]);
}

elseif ($action === 'buy') {
    if (!$user_id) die(json_encode(['success' => false, 'message' => 'Please log in']));
    
    $cat_id = (int)$_POST['category_id'];
    $quantity = (int)$_POST['quantity'];

    if ($quantity <= 0) die(json_encode(['success' => false, 'message' => 'Invalid quantity']));

    // 1. Get Category and User details
    $cat = $conn->query("SELECT title, price FROM social_categories WHERE id = $cat_id")->fetch_assoc();
    $user = $conn->query("SELECT balance, username FROM users WHERE id = $user_id")->fetch_assoc();
    
    $total_cost = $cat['price'] * $quantity;

    if ($user['balance'] < $total_cost) {
        die(json_encode(['success' => false, 'message' => 'Insufficient balance']));
    }

    // 2. Fetch the logins (Picking the oldest ones first)
    $stock_query = $conn->query("SELECT id, data_json FROM social_logins WHERE category_id = $cat_id LIMIT $quantity");
    
    if ($stock_query->num_rows < $quantity) {
        die(json_encode(['success' => false, 'message' => 'Out of stock!']));
    }

    $conn->begin_transaction();
    try {
        $purchased_data = [];
        $ids_to_delete = [];

        while ($row = $stock_query->fetch_assoc()) {
            $purchased_data[] = $row['data_json'];
            $ids_to_delete[] = $row['id'];
        }

        // 3. Format the data for the transaction table
        $login_details_string = implode("\n", $purchased_data);
        $description = "Purchased $quantity " . $cat['title'] . "(s). Details:\n" . $login_details_string;

        // 4. REMOVE from stock table
        $id_list = implode(",", $ids_to_delete);
        $conn->query("DELETE FROM social_logins WHERE id IN ($id_list)");

        // 5. DEDUCT balance
        $conn->query("UPDATE users SET balance = balance - $total_cost WHERE id = $user_id");

        // 6. SAVE to Transactions
        $stmt = $conn->prepare("INSERT INTO transactions (user_id, username, type, amount, description, status) VALUES (?, ?, 'purchase', ?, ?, 'completed')");
        $stmt->bind_param("isds", $user_id, $user['username'], $total_cost, $description);
        $stmt->execute();

        $conn->commit();
        echo json_encode(['success' => true, 'message' => 'Success! Logins saved to your transaction history.']);
    } catch (Exception $e) {
        $conn->rollback();
        echo json_encode(['success' => false, 'message' => 'Error: ' . $e->getMessage()]);
    }
}