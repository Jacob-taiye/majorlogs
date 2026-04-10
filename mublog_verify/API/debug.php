<?php
/**
 * Admin Credentials Diagnostic
 * Place this in your api/ folder temporarily to diagnose the issue
 * Access it via: http://localhost/mublog_social/api/diagnose.php
 */

require_once '../backend/config.php';

echo "<h2>Admin Credentials Diagnostic</h2>";
echo "<hr>";

try {
    $db = getDB();
    
    // Check if admins table exists
    $stmt = $db->query("SHOW TABLES LIKE 'admins'");
    if ($stmt->rowCount() === 0) {
        echo "<p style='color: red;'><strong>ERROR:</strong> 'admins' table does not exist!</p>";
        exit;
    }
    
    echo "<p style='color: green;'><strong>✓</strong> 'admins' table found</p>";
    
    // Check table structure
    echo "<h3>Table Structure:</h3>";
    $stmt = $db->query("DESCRIBE admins");
    echo "<table border='1' cellpadding='10'>";
    echo "<tr><th>Field</th><th>Type</th><th>Null</th><th>Key</th><th>Default</th><th>Extra</th></tr>";
    foreach ($stmt->fetchAll() as $row) {
        echo "<tr>";
        echo "<td>" . $row['Field'] . "</td>";
        echo "<td>" . $row['Type'] . "</td>";
        echo "<td>" . $row['Null'] . "</td>";
        echo "<td>" . $row['Key'] . "</td>";
        echo "<td>" . $row['Default'] . "</td>";
        echo "<td>" . $row['Extra'] . "</td>";
        echo "</tr>";
    }
    echo "</table>";
    
    // Check all admins in database
    echo "<h3>All Admin Users in Database:</h3>";
    $stmt = $db->query("SELECT id, username, email, role, password FROM admins");
    $admins = $stmt->fetchAll();
    
    if (count($admins) === 0) {
        echo "<p style='color: red;'><strong>ERROR:</strong> No admins found in database!</p>";
    } else {
        echo "<table border='1' cellpadding='10'>";
        echo "<tr><th>ID</th><th>Username</th><th>Email</th><th>Role</th><th>Password Hash</th><th>Hash Type</th></tr>";
        foreach ($admins as $admin) {
            $hashType = "UNKNOWN";
            if (strpos($admin['password'], '$2') === 0) {
                $hashType = "✓ BCRYPT (Correct)";
            } elseif (strpos($admin['password'], '$1') === 0) {
                $hashType = "MD5 (Wrong)";
            } else {
                $hashType = "❌ PLAIN TEXT (Wrong)";
            }
            
            echo "<tr>";
            echo "<td>" . $admin['id'] . "</td>";
            echo "<td>" . $admin['username'] . "</td>";
            echo "<td>" . $admin['email'] . "</td>";
            echo "<td>" . $admin['role'] . "</td>";
            echo "<td>" . substr($admin['password'], 0, 30) . "...</td>";
            echo "<td>" . $hashType . "</td>";
            echo "</tr>";
        }
        echo "</table>";
    }
    
    // Test password verification
    echo "<h3>Password Verification Test:</h3>";
    if (count($admins) > 0) {
        $admin = $admins[0];
        echo "<p>Testing with user: <strong>" . $admin['username'] . "</strong></p>";
        echo "<p>To verify your password, enter it below:</p>";
        
        if ($_POST && isset($_POST['test_password'])) {
            $testPassword = $_POST['test_password'];
            $result = password_verify($testPassword, $admin['password']);
            
            if ($result) {
                echo "<p style='color: green;'><strong>✓ Password matches!</strong></p>";
            } else {
                echo "<p style='color: red;'><strong>✗ Password does NOT match</strong></p>";
                echo "<p>Entered password: " . htmlspecialchars($testPassword) . "</p>";
                echo "<p>Password length: " . strlen($testPassword) . " characters</p>";
            }
        }
        
        echo "<form method='POST'>";
        echo "<input type='password' name='test_password' placeholder='Enter password to test' required>";
        echo "<button type='submit'>Test Password</button>";
        echo "</form>";
    }
    
} catch (PDOException $e) {
    echo "<p style='color: red;'><strong>Database Error:</strong> " . $e->getMessage() . "</p>";
}
?>

<hr>
<h3>Instructions:</h3>
<ol>
    <li>Check if the 'admin' user exists in the table above</li>
    <li>If it doesn't exist, you need to add it to the database</li>
    <li>If the password hash is marked as "PLAIN TEXT (Wrong)", you need to hash your password</li>
    <li>Use the password test form above to verify your password works</li>
</ol>

<h3>To Add/Update an Admin User:</h3>
<p>Run these SQL commands in phpMyAdmin or your MySQL client:</p>
<pre style='background: #f0f0f0; padding: 10px; border-radius: 5px;'>
-- To insert a new admin (change 'your_password' to your actual password)
INSERT INTO admins (username, password, email, role) 
VALUES ('admin', PASSWORD_HASH('your_password'), 'admin@mublog.com', 'admin');

-- Or to update existing admin password:
UPDATE admins SET password = PASSWORD_HASH('your_password') WHERE username = 'admin';
</pre>

<p><strong>Note:</strong> You'll need to replace PASSWORD_HASH with the actual PHP generated hash. Use this code:</p>
<pre style='background: #f0f0f0; padding: 10px; border-radius: 5px;'>
&lt;?php
echo password_hash('your_password_here', PASSWORD_BCRYPT);
?&gt;
</pre>