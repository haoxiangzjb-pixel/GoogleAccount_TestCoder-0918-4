<?php
/**
 * PHP Script for Processing Form Data
 * This script handles form submission, validates input, and saves data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define a function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted using POST method
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Initialize variables to store form data
    $name = $email = $message = "";
    $nameErr = $emailErr = "";
    $isValid = true;
    
    // Process name field
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $isValid = false;
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/",$name)) {
            $nameErr = "Only letters and white space allowed";
            $isValid = false;
        }
    }
    
    // Process email field
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $isValid = false;
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $isValid = false;
        }
    }
    
    // Process message field
    if (empty($_POST["message"])) {
        $message = "";
    } else {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If all validations pass, save the data
    if ($isValid) {
        // Prepare data to save
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $data .= "-------------------------\n";
        
        // Save to a file
        $filename = "form_submissions_" . date('Y-m-d') . ".txt";
        file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<h2>Form Submission Successful!</h2>";
        echo "<p>Thank you, <strong>" . $name . "</strong>, for your submission.</p>";
        echo "<p>We'll contact you at <em>" . $email . "</em> soon.</p>";
        echo '<p><a href="' . $_SERVER['PHP_SELF'] . '">Submit another form</a></p>';
    } else {
        // Display errors and show form again
        displayForm($name, $email, $message, $nameErr, $emailErr);
    }
} else {
    // If not a POST request, display the form
    displayForm();
}

// Function to display the HTML form
function displayForm($name = "", $email = "", $message = "", $nameErr = "", $emailErr = "") {
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Form Handler</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .error { color: #d32f2f; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input[type="text"], input[type="email"], textarea { 
                width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; 
                box-sizing: border-box; 
            }
            textarea { height: 100px; }
            input[type="submit"] { 
                background-color: #4CAF50; color: white; padding: 10px 20px; 
                border: none; border-radius: 4px; cursor: pointer; 
            }
            input[type="submit"]:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h2>Contact Form</h2>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]);?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="<?php echo $name; ?>">
                <span class="error"><?php echo $nameErr;?></span>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<?php echo $email; ?>">
                <span class="error"><?php echo $emailErr;?></span>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message"><?php echo $message; ?></textarea>
            </div>
            
            <div class="form-group">
                <input type="submit" value="Submit">
            </div>
        </form>
    </body>
    </html>
    <?php
}
?>