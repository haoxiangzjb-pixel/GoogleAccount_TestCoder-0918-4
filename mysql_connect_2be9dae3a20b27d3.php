<?php
// MySQL Database Connection Script

// Database configuration
$host = 'localhost';        // Database host
$username = 'your_username'; // Database username
$password = 'your_password'; // Database password
$dbname = 'your_database';   // Database name
$port = 3306;               // Database port (default: 3306)

try {
    // Create a new PDO instance
    $pdo = new PDO("mysql:host=$host;port=$port;dbname=$dbname", $username, $password);
    
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "Connected successfully to MySQL database!\n";
    
    // Example: Perform a simple query
    $stmt = $pdo->query("SELECT VERSION() as version");
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    echo "MySQL Version: " . $result['version'] . "\n";
    
} catch(PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage() . "\n";
}

// Alternative MySQLi connection method (uncomment to use)
/*
$mysqli = new mysqli($host, $username, $password, $dbname, $port);

if ($mysqli->connect_error) {
    die('Connection failed: ' . $mysqli->connect_error);
} else {
    echo "Connected successfully using MySQLi!\n";
}
*/

// Close connection (PDO will close automatically when the script ends)
// $pdo = null;
?>