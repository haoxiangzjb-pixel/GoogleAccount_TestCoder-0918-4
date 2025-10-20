<?php
/**
 * Form Processing Script
 * 
 * This script handles form submissions, validates input data,
 * and saves the processed data to a file with a random name.
 */

// Function to generate a random string for filename
function generateRandomFileName($length = 12) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.txt'; // Adding .txt extension for the saved data file
}

// Check if the form was submitted using POST method
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    
    // Sanitize and validate input data
    $name = !empty($_POST['name']) ? trim(htmlspecialchars($_POST['name'])) : '';
    $email = !empty($_POST['email']) ? trim(htmlspecialchars($_POST['email'])) : '';
    $subject = !empty($_POST['subject']) ? trim(htmlspecialchars($_POST['subject'])) : '';
    $message = !empty($_POST['message']) ? trim(htmlspecialchars($_POST['message'])) : '';
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = 'Name is required';
    }
    
    if (empty($email)) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format';
    }
    
    if (empty($message)) {
        $errors[] = 'Message is required';
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Prepare data to save
        $formData = [
            'name' => $name,
            'email' => $email,
            'subject' => $subject,
            'message' => $message,
            'submitted_at' => date('Y-m-d H:i:s'),
            'ip_address' => $_SERVER['REMOTE_ADDR'] ?? $_SERVER['HTTP_X_FORWARDED_FOR'] ?? 'Unknown'
        ];
        
        // Create a random filename for saving the data
        $randomFileName = generateRandomFileName();
        $filePath = __DIR__ . '/' . $randomFileName;
        
        // Save the form data to the file
        $dataToSave = "Form Submission Data\n";
        $dataToSave .= "------------------\n";
        foreach ($formData as $key => $value) {
            $dataToSave .= ucfirst(str_replace('_', ' ', $key)) . ": " . $value . "\n";
        }
        $dataToSave .= "\n";
        
        // Write to file
        $result = file_put_contents($filePath, $dataToSave, FILE_APPEND | LOCK_EX);
        
        if ($result !== false) {
            // Success response
            echo "<h2>Form Submitted Successfully!</h2>";
            echo "<p>Thank you, <strong>" . $name . "</strong>, for your message.</p>";
            echo "<p>Your data has been saved to the file: <strong>" . $randomFileName . "</strong></p>";
            echo '<p><a href="' . $_SERVER['PHP_SELF'] . '">Submit another form</a></p>';
        } else {
            // Error saving file
            echo "<h2>Error</h2>";
            echo "<p>There was an error saving your form data.</p>";
        }
    } else {
        // Display validation errors
        echo "<h2>Form Validation Errors:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . htmlspecialchars($error) . "</li>";
        }
        echo "</ul>";
        echo '<p><a href="#" onclick="javascript:history.back()">Go back to form</a></p>';
    }
} else {
    // Display the HTML form if not submitted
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
                margin: 0 auto;
                padding: 20px;
                background-color: #f5f5f5;
            }
            .form-container {
                background-color: white;
                padding: 30px;
                border-radius: 8px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }
            h1 {
                color: #333;
                text-align: center;
            }
            .form-group {
                margin-bottom: 20px;
            }
            label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
                color: #555;
            }
            input, textarea {
                width: 100%;
                padding: 10px;
                border: 1px solid #ddd;
                border-radius: 4px;
                box-sizing: border-box;
            }
            textarea {
                height: 120px;
                resize: vertical;
            }
            button {
                background-color: #4CAF50;
                color: white;
                padding: 12px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                font-size: 16px;
                width: 100%;
            }
            button:hover {
                background-color: #45a049;
            }
        </style>
    </head>
    <body>
        <div class="form-container">
            <h1>Contact Form</h1>
            <form method="POST" action="">
                <div class="form-group">
                    <label for="name">Name *</label>
                    <input type="text" id="name" name="name" required>
                </div>
                
                <div class="form-group">
                    <label for="email">Email *</label>
                    <input type="email" id="email" name="email" required>
                </div>
                
                <div class="form-group">
                    <label for="subject">Subject</label>
                    <input type="text" id="subject" name="subject">
                </div>
                
                <div class="form-group">
                    <label for="message">Message *</label>
                    <textarea id="message" name="message" placeholder="Enter your message here..." required></textarea>
                </div>
                
                <button type="submit">Submit Form</button>
            </form>
        </div>
    </body>
    </html>
    <?php
}
?>