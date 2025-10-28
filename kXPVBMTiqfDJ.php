<?php
/**
 * Form Processing Script
 * Handles form submissions and saves data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    
    // Sanitize and collect form data
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $formData[$key] = array_map('htmlspecialchars', $value);
        } else {
            $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Example: Save form data to a file (in a real application, you might save to database)
    $timestamp = date('Y-m-d H:i:s');
    $logEntry = "Form submission at {$timestamp}:\n";
    foreach ($formData as $key => $value) {
        if (is_array($value)) {
            $logEntry .= "{$key}: " . implode(', ', $value) . "\n";
        } else {
            $logEntry .= "{$key}: {$value}\n";
        }
    }
    $logEntry .= "---\n\n";
    
    // Write to log file
    file_put_contents('form_submissions.log', $logEntry, FILE_APPEND | LOCK_EX);
    
    // Prepare success response
    $response = [
        'status' => 'success',
        'message' => 'Form submitted successfully!',
        'data' => $formData
    ];
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Form Handler</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea, select { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Form Handler Test</h1>
        <form method="POST" action="">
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
                <textarea id="message" name="message" rows="5"></textarea>
            </div>
            
            <div class="form-group">
                <label for="subject">Subject:</label>
                <select id="subject" name="subject">
                    <option value="general">General Inquiry</option>
                    <option value="support">Support</option>
                    <option value="feedback">Feedback</option>
                </select>
            </div>
            
            <button type="submit">Submit Form</button>
        </form>
        
        <?php if (isset($response)): ?>
            <div style="margin-top: 20px; padding: 15px; background-color: #dff0d8; border: 1px solid #d6e9c6; border-radius: 4px;">
                <h3>Submission Result:</h3>
                <p><strong>Status:</strong> <?php echo $response['status']; ?></p>
                <p><strong>Message:</strong> <?php echo $response['message']; ?></p>
                <h4>Submitted Data:</h4>
                <pre><?php print_r($response['data']); ?></pre>
            </div>
        <?php endif; ?>
    </body>
    </html>
    <?php
    return;
}
?>