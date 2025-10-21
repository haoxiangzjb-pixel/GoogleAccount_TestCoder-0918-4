// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            throw new Error('Array must contain only integers');
        }
        return num % 2 === 0;
    });
}

// Function to save filtered even numbers to a randomly named file
function saveEvenNumbersToFile(arr, fs) {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFileName = generateRandomFileName();
    
    // Convert the array to a JSON string for saving
    const dataToSave = JSON.stringify(evenNumbers, null, 2);
    
    fs.writeFileSync(randomFileName, dataToSave);
    
    console.log(`Filtered even numbers saved to ${randomFileName}`);
    return randomFileName;
}

// Helper function to generate a random file name
function generateRandomFileName() {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const fileNameLength = 10; // Length of the random part of the filename
    
    for (let i = 0; i < fileNameLength; i++) {
        result += characters.charAt(Math.floor(Math.random() * characters.length));
    }
    
    return `/workspace/${result}_even_numbers.json`;
}

// Example usage
const fs = require('fs');

// Example array
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];

try {
    const evenNumbers = filterEvenNumbers(numbers);
    console.log('Even numbers:', evenNumbers);
    
    // Save to a randomly named file
    saveEvenNumbersToFile(numbers, fs);
} catch (error) {
    console.error('Error:', error.message);
}