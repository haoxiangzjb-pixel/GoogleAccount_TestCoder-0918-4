<?php
/**
 * PHP script to connect to a MySQL database
 * This script demonstrates various ways to connect to MySQL using PHP
 */

// Database configuration
$host = 'localhost'; // Change this to your MySQL host
$dbname = 'your_database_name'; // Change this to your database name
$username = 'your_username'; // Change this to your MySQL username
$password = 'your_password'; // Change this to your MySQL password
$charset = 'utf8mb4';

// Data Source Name (DSN)
$dsn = "mysql:host=$host;dbname=$dbname;charset=$charset";

// PDO options for security and error handling
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    // Create a new PDO instance
    $pdo = new PDO($dsn, $username, $password, $options);
    echo "Connected to the MySQL database successfully!\n";
    
    // Example query to test the connection
    $stmt = $pdo->query("SELECT VERSION()");
    $version = $stmt->fetch();
    echo "MySQL version: " . $version['VERSION()'] . "\n";
    
} catch (PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage() . "\n";
    exit(1);
}

// Close the connection (optional as it will close automatically at the end of the script)
$pdo = null;
?>