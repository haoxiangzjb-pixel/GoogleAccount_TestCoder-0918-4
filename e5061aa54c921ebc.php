<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and saves data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define the form processing function
function processForm() {
    $errors = [];
    $success = false;
    $formData = [];

    // Check if form was submitted via POST
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        // Sanitize and validate inputs
        if (isset($_POST['name'])) {
            $name = trim($_POST['name']);
            if (empty($name)) {
                $errors[] = "Name is required.";
            } elseif (strlen($name) > 100) {
                $errors[] = "Name is too long (max 100 characters).";
            } else {
                $formData['name'] = htmlspecialchars($name, ENT_QUOTES, 'UTF-8');
            }
        }

        if (isset($_POST['email'])) {
            $email = trim($_POST['email']);
            if (empty($email)) {
                $errors[] = "Email is required.";
            } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
                $errors[] = "Invalid email format.";
            } else {
                $formData['email'] = htmlspecialchars($email, ENT_QUOTES, 'UTF-8');
            }
        }

        if (isset($_POST['message'])) {
            $message = trim($_POST['message']);
            if (empty($message)) {
                $errors[] = "Message is required.";
            } elseif (strlen($message) > 1000) {
                $errors[] = "Message is too long (max 1000 characters).";
            } else {
                $formData['message'] = htmlspecialchars($message, ENT_QUOTES, 'UTF-8');
            }
        }

        // If no errors, save the data
        if (empty($errors)) {
            $success = saveFormData($formData);
            if (!$success) {
                $errors[] = "Failed to save form data.";
            }
        }
    }

    return ['success' => $success, 'errors' => $errors, 'formData' => $formData];
}

// Function to save form data to a file
function saveFormData($data) {
    $timestamp = date('Y-m-d H:i:s');
    $entry = "=== Form Submission ({$timestamp}) ===\n";
    foreach ($data as $key => $value) {
        $entry .= ucfirst($key) . ": " . $value . "\n";
    }
    $entry .= "---\n\n";

    $filename = 'form_submissions.txt';
    return file_put_contents($filename, $entry, FILE_APPEND | LOCK_EX) !== false;
}

// Process the form
$result = processForm();

// Display the form and results
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Processing Example</title>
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
        input, textarea {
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
        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
        .success {
            color: green;
            padding: 10px;
            background-color: #dff0d8;
            border: 1px solid #d6e9c6;
            border-radius: 4px;
            margin: 10px 0;
        }
        .error {
            color: red;
            padding: 10px;
            background-color: #f2dede;
            border: 1px solid #ebccd1;
            border-radius: 4px;
            margin: 10px 0;
        }
    </style>
</head>
<body>
    <h1>Contact Form</h1>

    <?php if ($result['success']): ?>
        <div class="success">Form submitted successfully! Data has been saved.</div>
    <?php endif; ?>

    <?php if (!empty($result['errors'])): ?>
        <div class="error">
            <strong>Errors:</strong>
            <ul>
                <?php foreach ($result['errors'] as $error): ?>
                    <li><?php echo htmlspecialchars($error, ENT_QUOTES, 'UTF-8'); ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>

    <form method="post" action="">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? htmlspecialchars($_POST['name'], ENT_QUOTES, 'UTF-8') : ''; ?>">
        </div>

        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email'], ENT_QUOTES, 'UTF-8') : ''; ?>">
        </div>

        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message"><?php echo isset($_POST['message']) ? htmlspecialchars($_POST['message'], ENT_QUOTES, 'UTF-8') : ''; ?></textarea>
        </div>

        <button type="submit">Submit</button>
    </form>

    <h2>Form Processing Information</h2>
    <p>This script demonstrates how to process HTML forms in PHP, including:</p>
    <ul>
        <li>Validating input data</li>
        <li>Sanitizing user input</li>
        <li>Handling form submission</li>
        <li>Saving data to a file</li>
        <li>Displaying success/error messages</li>
    </ul>
</body>
</html>