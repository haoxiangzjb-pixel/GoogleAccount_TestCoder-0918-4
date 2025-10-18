<?php
/**
 * Form Processing Script
 * Handles form submissions and saves data
 */

// Function to generate a random filename
function generateRandomFileName($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    
    // Example: process common form fields
    if (isset($_POST['name'])) {
        $formData['name'] = htmlspecialchars($_POST['name']);
    }
    
    if (isset($_POST['email'])) {
        $formData['email'] = filter_var($_POST['email'], FILTER_SANITIZE_EMAIL);
    }
    
    if (isset($_POST['message'])) {
        $formData['message'] = htmlspecialchars($_POST['message']);
    }
    
    // Additional fields can be added as needed
    foreach ($_POST as $key => $value) {
        if (!in_array($key, ['name', 'email', 'message'])) {
            $formData[$key] = is_array($value) ? array_map('htmlspecialchars', $value) : htmlspecialchars($value);
        }
    }
    
    // Validate email if provided
    if (isset($formData['email']) && !filter_var($formData['email'], FILTER_VALIDATE_EMAIL)) {
        $error = "Invalid email format";
        echo json_encode(['status' => 'error', 'message' => $error]);
        exit;
    }
    
    // Save form data to a file (optional)
    $dataFile = 'form_submissions.txt';
    $logEntry = date('Y-m-d H:i:s') . " - " . json_encode($formData) . "\n";
    file_put_contents($dataFile, $logEntry, FILE_APPEND | LOCK_EX);
    
    // Send success response
    echo json_encode([
        'status' => 'success',
        'message' => 'Form submitted successfully!',
        'data' => $formData
    ]);
} else {
    // If accessed directly without POST, show a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="POST" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message" rows="5" cols="40"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    <?php
}
?>