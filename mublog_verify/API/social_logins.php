<?php
/**
 * Social Logins Management API
 * Handles creation, editing, deletion of categories and subcategories
 * Path: api/social_logins.php
 */

session_start();
require_once '../backend/config.php';

// Check if admin is logged in
if (!isset($_SESSION['admin_id']) && $_SESSION['user_type'] !== 'admin') {
    jsonResponse(false, 'Unauthorized access');
}

// Get request method and action (from both GET and POST)
$method = $_SERVER['REQUEST_METHOD'];
$action = $_GET['action'] ?? $_POST['action'] ?? '';

error_log("=== Social Logins API ===");
error_log("Method: $method, Action: $action");

try {
    $db = getDB();

    // CREATE TABLES IF NOT EXISTS
    $db->exec("
        CREATE TABLE IF NOT EXISTS social_login_categories (
            id INT AUTO_INCREMENT PRIMARY KEY,
            name VARCHAR(255) NOT NULL UNIQUE,
            image LONGBLOB,
            image_type VARCHAR(50),
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ");

    $db->exec("
        CREATE TABLE IF NOT EXISTS social_login_subcategories (
            id INT AUTO_INCREMENT PRIMARY KEY,
            category_id INT NOT NULL,
            name VARCHAR(255) NOT NULL,
            table_name VARCHAR(255) NOT NULL UNIQUE,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            FOREIGN KEY (category_id) REFERENCES social_login_categories(id) ON DELETE CASCADE
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ");

    // ===== GET ACTIONS =====

    if ($method === 'GET' && $action === 'get_categories') {
        $stmt = $db->query("SELECT * FROM social_login_categories ORDER BY created_at DESC");
        $categories = $stmt->fetchAll();

        foreach ($categories as &$category) {
            $stmt = $db->prepare("SELECT * FROM social_login_subcategories WHERE category_id = ?");
            $stmt->execute([$category['id']]);
            $category['subcategories'] = $stmt->fetchAll();
            unset($category['image']);
        }

        jsonResponse(true, 'Categories fetched', $categories);
    }

    if ($method === 'GET' && $action === 'get_image') {
        $categoryId = intval($_GET['category_id'] ?? 0);
        
        if ($categoryId === 0) {
            jsonResponse(false, 'Category ID required');
        }

        $stmt = $db->prepare("SELECT image, image_type FROM social_login_categories WHERE id = ?");
        $stmt->execute([$categoryId]);
        $result = $stmt->fetch();

        if (!$result || !$result['image']) {
            jsonResponse(false, 'Image not found');
        }

        header('Content-Type: ' . ($result['image_type'] ?? 'image/jpeg'));
        echo $result['image'];
        exit;
    }

    if ($method === 'GET' && $action === 'get_columns') {
        $categoryId = intval($_GET['category_id'] ?? 0);

        if ($categoryId === 0) {
            jsonResponse(false, 'Category ID required');
        }

        $db->exec("
            CREATE TABLE IF NOT EXISTS social_login_category_columns (
                id INT AUTO_INCREMENT PRIMARY KEY,
                category_id INT NOT NULL,
                column_name VARCHAR(255) NOT NULL,
                FOREIGN KEY (category_id) REFERENCES social_login_categories(id) ON DELETE CASCADE
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
        ");

        $stmt = $db->prepare("SELECT column_name FROM social_login_category_columns WHERE category_id = ? ORDER BY id");
        $stmt->execute([$categoryId]);
        $columns = $stmt->fetchAll(PDO::FETCH_COLUMN);

        jsonResponse(true, 'Columns fetched', $columns);
    }

    if ($method === 'GET' && $action === 'get_subcategory_columns') {
        $subcategoryId = intval($_GET['subcategory_id'] ?? 0);

        if ($subcategoryId === 0) {
            jsonResponse(false, 'Subcategory ID required');
        }

        $db->exec("
            CREATE TABLE IF NOT EXISTS social_login_subcategory_columns (
                id INT AUTO_INCREMENT PRIMARY KEY,
                subcategory_id INT NOT NULL,
                column_name VARCHAR(255) NOT NULL,
                FOREIGN KEY (subcategory_id) REFERENCES social_login_subcategories(id) ON DELETE CASCADE
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
        ");

        $stmt = $db->prepare("SELECT column_name FROM social_login_subcategory_columns WHERE subcategory_id = ? ORDER BY id");
        $stmt->execute([$subcategoryId]);
        $columns = $stmt->fetchAll(PDO::FETCH_COLUMN);

        jsonResponse(true, 'Columns fetched', $columns);
    }

    // ===== POST ACTIONS =====

    if ($method === 'POST' && $action === 'create_category') {
        error_log("Creating category...");
        
        $name = sanitize($_POST['name'] ?? '');
        $columns = isset($_POST['columns']) ? json_decode($_POST['columns'], true) : [];

        if (empty($name)) {
            jsonResponse(false, 'Category name required');
        }

        if (!is_array($columns) || empty($columns)) {
            jsonResponse(false, 'At least one column required');
        }

        // Validate column names
        foreach ($columns as $column) {
            if (!preg_match('/^[a-zA-Z0-9_]+$/', $column)) {
                jsonResponse(false, 'Invalid column name: ' . $column);
            }
        }

        // Handle image
        $image = null;
        $imageType = null;
        if (isset($_FILES['image']) && $_FILES['image']['error'] === UPLOAD_ERR_OK) {
            $imageType = mime_content_type($_FILES['image']['tmp_name']);
            $image = file_get_contents($_FILES['image']['tmp_name']);
        }

        // Insert category
        $stmt = $db->prepare("INSERT INTO social_login_categories (name, image, image_type) VALUES (?, ?, ?)");
        $stmt->execute([$name, $image, $imageType]);
        $categoryId = $db->lastInsertId();

        // Create dynamic table
        $tableName = 'social_login_' . strtolower(preg_replace('/[^a-zA-Z0-9_]/', '_', $name)) . '_' . $categoryId;
        
        $columnDefs = implode(', ', array_map(fn($col) => '`' . $col . '` TEXT NULL', $columns));

        $sql = "CREATE TABLE IF NOT EXISTS `$tableName` (
            id INT AUTO_INCREMENT PRIMARY KEY,
            $columnDefs,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4";

        $db->exec($sql);

        // Create columns table if not exists
        $db->exec("
            CREATE TABLE IF NOT EXISTS social_login_category_columns (
                id INT AUTO_INCREMENT PRIMARY KEY,
                category_id INT NOT NULL,
                column_name VARCHAR(255) NOT NULL,
                FOREIGN KEY (category_id) REFERENCES social_login_categories(id) ON DELETE CASCADE
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
        ");

        // Store columns
        $stmt = $db->prepare("INSERT INTO social_login_category_columns (category_id, column_name) VALUES (?, ?)");
        foreach ($columns as $col) {
            $stmt->execute([$categoryId, $col]);
        }

        error_log("Category created: ID=$categoryId, Table=$tableName");
        jsonResponse(true, 'Category created successfully', [
            'id' => $categoryId,
            'name' => $name,
            'table_name' => $tableName
        ]);
    }

    if ($method === 'POST' && $action === 'create_subcategory') {
        error_log("Creating subcategory...");
        
        $categoryId = intval($_POST['category_id'] ?? 0);
        $name = sanitize($_POST['name'] ?? '');
        $columns = isset($_POST['columns']) ? json_decode($_POST['columns'], true) : [];

        if ($categoryId === 0) {
            jsonResponse(false, 'Category ID required');
        }

        if (empty($name)) {
            jsonResponse(false, 'Subcategory name required');
        }

        if (!is_array($columns) || empty($columns)) {
            jsonResponse(false, 'At least one column required');
        }

        // Validate columns
        foreach ($columns as $column) {
            if (!preg_match('/^[a-zA-Z0-9_]+$/', $column)) {
                jsonResponse(false, 'Invalid column name: ' . $column);
            }
        }

        // Get category
        $stmt = $db->prepare("SELECT name FROM social_login_categories WHERE id = ?");
        $stmt->execute([$categoryId]);
        $category = $stmt->fetch();

        if (!$category) {
            jsonResponse(false, 'Category not found');
        }

        // Create table
        $tableName = 'social_login_' . strtolower(preg_replace('/[^a-zA-Z0-9_]/', '_', $category['name'])) . '_' . 
                     strtolower(preg_replace('/[^a-zA-Z0-9_]/', '_', $name)) . '_' . $categoryId;

        $columnDefs = implode(', ', array_map(fn($col) => '`' . $col . '` TEXT NULL', $columns));

        $sql = "CREATE TABLE IF NOT EXISTS `$tableName` (
            id INT AUTO_INCREMENT PRIMARY KEY,
            $columnDefs,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4";

        $db->exec($sql);

        // Create columns table
        $db->exec("
            CREATE TABLE IF NOT EXISTS social_login_subcategory_columns (
                id INT AUTO_INCREMENT PRIMARY KEY,
                subcategory_id INT NOT NULL,
                column_name VARCHAR(255) NOT NULL,
                FOREIGN KEY (subcategory_id) REFERENCES social_login_subcategories(id) ON DELETE CASCADE
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
        ");

        // Insert subcategory
        $stmt = $db->prepare("INSERT INTO social_login_subcategories (category_id, name, table_name) VALUES (?, ?, ?)");
        $stmt->execute([$categoryId, $name, $tableName]);
        $subcategoryId = $db->lastInsertId();

        // Store columns
        $stmt = $db->prepare("INSERT INTO social_login_subcategory_columns (subcategory_id, column_name) VALUES (?, ?)");
        foreach ($columns as $col) {
            $stmt->execute([$subcategoryId, $col]);
        }

        error_log("Subcategory created: ID=$subcategoryId");
        jsonResponse(true, 'Subcategory created successfully', [
            'id' => $subcategoryId,
            'category_id' => $categoryId,
            'name' => $name,
            'table_name' => $tableName
        ]);
    }

    if ($method === 'POST' && $action === 'delete_category') {
        $categoryId = intval($_POST['id'] ?? 0);

        if ($categoryId === 0) {
            jsonResponse(false, 'Category ID required');
        }

        $stmt = $db->prepare("SELECT name FROM social_login_categories WHERE id = ?");
        $stmt->execute([$categoryId]);
        $category = $stmt->fetch();

        if (!$category) {
            jsonResponse(false, 'Category not found');
        }

        $tableName = 'social_login_' . strtolower(preg_replace('/[^a-zA-Z0-9_]/', '_', $category['name'])) . '_' . $categoryId;
        $db->exec("DROP TABLE IF EXISTS `$tableName`");

        $stmt = $db->prepare("DELETE FROM social_login_categories WHERE id = ?");
        $stmt->execute([$categoryId]);

        jsonResponse(true, 'Category deleted successfully');
    }

    if ($method === 'POST' && $action === 'delete_subcategory') {
        $subcategoryId = intval($_POST['id'] ?? 0);

        if ($subcategoryId === 0) {
            jsonResponse(false, 'Subcategory ID required');
        }

        $stmt = $db->prepare("SELECT table_name FROM social_login_subcategories WHERE id = ?");
        $stmt->execute([$subcategoryId]);
        $subcategory = $stmt->fetch();

        if (!$subcategory) {
            jsonResponse(false, 'Subcategory not found');
        }

        $db->exec("DROP TABLE IF EXISTS `" . $subcategory['table_name'] . "`");

        $stmt = $db->prepare("DELETE FROM social_login_subcategories WHERE id = ?");
        $stmt->execute([$subcategoryId]);

        jsonResponse(true, 'Subcategory deleted successfully');
    }

    // If no action matched
    error_log("INVALID ACTION: $action");
    jsonResponse(false, 'Invalid action: ' . $action);

} catch (PDOException $e) {
    error_log("DB Error: " . $e->getMessage());
    jsonResponse(false, 'Database error: ' . $e->getMessage());
} catch (Exception $e) {
    error_log("Error: " . $e->getMessage());
    jsonResponse(false, 'Error: ' . $e->getMessage());
}