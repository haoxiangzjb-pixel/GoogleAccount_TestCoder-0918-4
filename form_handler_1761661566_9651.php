<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, sanitizes data, and saves to a file
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Function to validate required fields
function validateRequired($field, $fieldName) {
    if (empty($field)) {
        return $fieldName . " is required.<br>";
    }
    return "";
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $errors = "";
    
    // Process and validate form fields
    $name = sanitizeInput($_POST["name"] ?? "");
    $email = sanitizeInput($_POST["email"] ?? "");
    $message = sanitizeInput($_POST["message"] ?? "");
    
    // Validate required fields
    $errors .= validateRequired($name, "Name");
    $errors .= validateRequired($email, "Email");
    $errors .= validateRequired($message, "Message");
    
    // Validate email format
    if (!validateEmail($email)) {
        $errors .= "Invalid email format.<br>";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Prepare data to save
        $formData = [
            "name" => $name,
            "email" => $email,
            "message" => $message,
            "timestamp" => date("Y-m-d H:i:s")
        ];
        
        // Convert to JSON for storage
        $json = json_encode($formData, JSON_PRETTY_PRINT);
        
        // Save to a file
        $dataFile = __DIR__ . "/form_submissions.json";
        $existingData = [];
        
        // Read existing data if file exists
        if (file_exists($dataFile)) {
            $existingContent = file_get_contents($dataFile);
            $existingData = json_decode($existingContent, true) ?: [];
        }
        
        // Add new submission
        $existingData[] = $formData;
        
        // Write back to file
        file_put_contents($dataFile, json_encode($existingData, JSON_PRETTY_PRINT));
        
        // Success response
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Thank you, {$name}. Your message has been received.</p>";
        echo "<p><a href=".$_SERVER["PHP_SELF"].">Submit another form</a></p>";
    } else {
        // Display errors
        echo "<h2>Error(s) occurred:</h2>";
        echo "<div style=color: red;>{$errors}</div>";
        echo "<p><a href=".$_SERVER["PHP_SELF"].">Go back to form</a></p>";
    }
} else {
    // Display the form
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>
