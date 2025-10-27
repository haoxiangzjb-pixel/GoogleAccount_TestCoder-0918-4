<?php
/**
 * PHP Script for Processing Form Data
 * This script handles form submission, validates input, sanitizes data, and processes it.
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define variables and initialize with empty values
$name = $email = $message = "";
$name_err = $email_err = $message_err = "";

// Process form data when form is submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Validate name
    if (empty(trim($_POST["name"]))) {
        $name_err = "Please enter your name.";
    } else {
        $name = sanitize_input($_POST["name"]);
        if (strlen($name) < 2) {
            $name_err = "Name must be at least 2 characters long.";
        }
    }
    
    // Validate email
    if (empty(trim($_POST["email"]))) {
        $email_err = "Please enter your email.";
    } else {
        $email = sanitize_input($_POST["email"]);
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $email_err = "Invalid email format.";
        }
    }
    
    // Validate message
    if (empty(trim($_POST["message"]))) {
        $message_err = "Please enter a message.";
    } else {
        $message = sanitize_input($_POST["message"]);
        if (strlen($message) < 10) {
            $message_err = "Message must be at least 10 characters long.";
        }
    }
    
    // Check if there are no errors, then process the data
    if (empty($name_err) && empty($email_err) && empty($message_err)) {
        // In a real application, you might save to database or send an email
        // For this example, we'll just show a success message
        
        // Log the submission (in a real app, you'd use a proper logging mechanism)
        $log_entry = date('Y-m-d H:i:s') . " - Form submitted by: " . $name . " (" . $email . ")\n";
        file_put_contents("form_submissions.log", $log_entry, FILE_APPEND | LOCK_EX);
        
        // Set success message
        $success_message = "Thank you, " . htmlspecialchars($name) . "! Your message has been received.";
    }
}

// Function to sanitize input data
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Processor</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="email"], textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea {
            height: 100px;
            resize: vertical;
        }
        .error {
            color: red;
            font-size: 0.9em;
        }
        .success {
            color: green;
            font-weight: bold;
            margin-bottom: 15px;
        }
        .btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php 
    if (!empty($success_message)) {
        echo '<div class="success">' . $success_message . '</div>';
    }
    ?>
    
    <form action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>" method="post">
        <div class="form-group">
            <label for="name">Name *</label>
            <input type="text" id="name" name="name" value="<?php echo $name; ?>">
            <?php if (!empty($name_err)) echo '<div class="error">' . $name_err . '</div>'; ?>
        </div>
        
        <div class="form-group">
            <label for="email">Email *</label>
            <input type="email" id="email" name="email" value="<?php echo $email; ?>">
            <?php if (!empty($email_err)) echo '<div class="error">' . $email_err . '</div>'; ?>
        </div>
        
        <div class="form-group">
            <label for="message">Message *</label>
            <textarea id="message" name="message"><?php echo $message; ?></textarea>
            <?php if (!empty($message_err)) echo '<div class="error">' . $message_err . '</div>'; ?>
        </div>
        
        <input type="submit" class="btn" value="Submit">
    </form>
    
    <p><small>Fields marked with * are required.</small></p>
</body>
</html>