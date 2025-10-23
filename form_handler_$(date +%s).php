<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, sanitizes data, and processes it
 */

// Generate a random filename for this script
$random_filename = 'form_handler_' . time() . '_' . rand(1000, 9999) . '.php';

// Set content type to HTML to display results properly
header('Content-Type: text/html; charset=utf-8');

// Check if the form was submitted using POST method
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Initialize an array to store form data
    $formData = [];
    $errors = [];

    // Process each form field, sanitize input, and validate
    if (isset($_POST['name'])) {
        $name = trim($_POST['name']);
        if (empty($name)) {
            $errors[] = 'Name is required.';
        } elseif (strlen($name) < 2) {
            $errors[] = 'Name must be at least 2 characters long.';
        } else {
            $formData['name'] = htmlspecialchars($name, ENT_QUOTES, 'UTF-8');
        }
    }

    if (isset($_POST['email'])) {
        $email = trim($_POST['email']);
        if (empty($email)) {
            $errors[] = 'Email is required.';
        } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors[] = 'Invalid email format.';
        } else {
            $formData['email'] = htmlspecialchars($email, ENT_QUOTES, 'UTF-8');
        }
    }

    if (isset($_POST['message'])) {
        $message = trim($_POST['message']);
        if (empty($message)) {
            $errors[] = 'Message is required.';
        } elseif (strlen($message) > 1000) {
            $errors[] = 'Message is too long (max 1000 characters).';
        } else {
            $formData['message'] = htmlspecialchars($message, ENT_QUOTES, 'UTF-8');
        }
    }

    // If no errors, process the form data
    if (empty($errors)) {
        // Save form data to a file (for demonstration purposes)
        $logData = date('Y-m-d H:i:s') . " - Name: {$formData['name']}, Email: {$formData['email']}, Message: {$formData['message']}\n";
        file_put_contents('form_submissions.txt', $logData, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .success { color: #2ecc71; }
                .info { margin-top: 20px; }
                .form-data { background-color: #f9f9f9; padding: 15px; border-left: 4px solid #3498db; margin: 15px 0; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h1 class='success'>Form Submitted Successfully!</h1>
                <p>Thank you for your submission, <strong>{$formData['name']}</strong>.</p>
                
                <div class='info'>
                    <h3>Submitted Information:</h3>
                    <div class='form-data'>
                        <p><strong>Name:</strong> {$formData['name']}</p>
                        <p><strong>Email:</strong> {$formData['email']}</p>
                        <p><strong>Message:</strong> {$formData['message']}</p>
                    </div>
                </div>
                
                <p>Your information has been processed securely.</p>
            </div>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .error { color: #e74c3c; }
                .error-list { background-color: #fadbd8; padding: 15px; border-left: 4px solid #e74c3c; margin: 15px 0; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h1 class='error'>Form Submission Errors</h1>
                <div class='error-list'>
                    <ul>";
        foreach ($errors as $error) {
            echo "<li>" . htmlspecialchars($error, ENT_QUOTES, 'UTF-8') . "</li>";
        }
        echo "      </ul>
                </div>
                <p>Please go back and correct the errors.</p>
            </div>
        </body>
        </html>";
    }
} else {
    // Display the form if not submitted
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 20px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 120px; resize: vertical; }
            button { background-color: #3498db; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
            button:hover { background-color: #2980b9; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h1>Contact Form</h1>
            <form method='post' action=''>
                <div class='form-group'>
                    <label for='name'>Name *</label>
                    <input type='text' id='name' name='name' required>
                </div>
                
                <div class='form-group'>
                    <label for='email'>Email *</label>
                    <input type='email' id='email' name='email' required>
                </div>
                
                <div class='form-group'>
                    <label for='message'>Message *</label>
                    <textarea id='message' name='message' placeholder='Enter your message here...' required></textarea>
                </div>
                
                <button type='submit'>Submit</button>
            </form>
        </div>
    </body>
    </html>";
}
?>