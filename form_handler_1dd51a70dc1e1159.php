<?php
// PHP script to handle form processing
// This script demonstrates processing a simple form with name and email fields

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize and validate input data
    $name = isset($_POST['name']) ? trim(htmlspecialchars($_POST['name'])) : '';
    $email = isset($_POST['email']) ? trim(htmlspecialchars($_POST['email'])) : '';
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // In a real application, you might save to database, send email, etc.
        // For this example, we'll just save to a text file
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $data .= "------------------------\n";
        
        // Save to file
        file_put_contents('form_submissions.txt', $data, FILE_APPEND | LOCK_EX);
        
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Name: " . $name . "</p>";
        echo "<p>Email: " . $email . "</p>";
        echo '<p><a href="/">Go back to form</a></p>';
    } else {
        // Display errors
        echo "<h2>Errors occurred:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo '<p><a href="/">Go back to form</a></p>';
    }
} else {
    // Display the form if not a POST request
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="post" action="">
            <div>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required><br>
            </div>
            <div>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required><br>
            </div>
            <div>
                <input type="submit" value="Submit">
            </div>
        </form>
    </body>
    </html>
    <?php
}
?>