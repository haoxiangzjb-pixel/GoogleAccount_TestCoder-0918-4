<?php
/**
 * MySQL Database Connection Script
 * 
 * This script connects to a MySQL database using PDO.
 * Update the connection parameters with your actual database credentials.
 */

// Database connection parameters
$host = 'localhost';
$dbname = 'your_database_name';
$username = 'your_username';
$password = 'your_password';

try {
    // Create a new PDO connection
    $pdo = new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8mb4",
        $username,
        $password,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES => false,
        ]
    );
    
    // Connection successful
    echo "Connected to database successfully!\n";
    
    // Example query
    $stmt = $pdo->query("SELECT 1 as test");
    $result = $stmt->fetch();
    
    if ($result) {
        echo "Database query executed successfully.\n";
    }
    
} catch (PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage() . "\n";
    exit(1);
}

// Close the connection (optional, PHP does this automatically at script end)
$pdo = null;
?>
