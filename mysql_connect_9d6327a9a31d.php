<?php
/**
 * PHP Script to Connect to MySQL Database
 * This script demonstrates various methods to connect to a MySQL database
 */

// Method 1: Using MySQLi (Procedural)
$servername = "localhost";
$username = "your_username";
$password = "your_password";
$dbname = "your_database";

// Create connection
$conn = mysqli_connect($servername, $username, $password, $dbname);

// Check connection
if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}
echo "Connected successfully using MySQLi (Procedural)\n";

// Close connection
mysqli_close($conn);

// Method 2: Using MySQLi (Object-Oriented)
class MySQLiConnection {
    private $servername;
    private $username;
    private $password;
    private $dbname;
    private $conn;

    public function __construct($servername, $username, $password, $dbname) {
        $this->servername = $servername;
        $this->username = $username;
        $this->password = $password;
        $this->dbname = $dbname;
        
        $this->conn = new mysqli($this->servername, $this->username, $this->password, $this->dbname);
        
        if ($this->conn->connect_error) {
            die("Connection failed: " . $this->conn->connect_error);
        }
        echo "Connected successfully using MySQLi (Object-Oriented)\n";
    }
    
    public function getConnection() {
        return $this->conn;
    }
    
    public function closeConnection() {
        $this->conn->close();
    }
}

// Example usage (uncomment to use):
// $db = new MySQLiConnection("localhost", "your_username", "your_password", "your_database");
// $db->closeConnection();

// Method 3: Using PDO
try {
    $pdo = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully using PDO\n";
} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage() . "\n";
}

// Example query (uncomment to use after setting up proper credentials):
/*
$sql = "SELECT id, firstname, lastname FROM users";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {
        echo "id: " . $row["id"]. " - Name: " . $row["firstname"]. " " . $row["lastname"]. "<br>";
    }
} else {
    echo "0 results";
}
*/

echo "Script execution completed.\n";
?>