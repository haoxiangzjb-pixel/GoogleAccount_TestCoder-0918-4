/**
 * Generates and outputs the Fibonacci sequence up to n terms
 * @param {number} n - Number of terms to generate
 * @returns {Array} - Array containing the Fibonacci sequence
 */
function fibonacciSequence(n) {
    if (n <= 0) {
        console.log("Number of terms must be greater than 0");
        return [];
    } else if (n === 1) {
        console.log([0]);
        return [0];
    } else if (n === 2) {
        console.log([0, 1]);
        return [0, 1];
    }

    let sequence = [0, 1];
    
    for (let i = 2; i < n; i++) {
        let nextTerm = sequence[i - 1] + sequence[i - 2];
        sequence.push(nextTerm);
    }
    
    console.log(sequence);
    return sequence;
}

// Example usage:
// fibonacciSequence(10); // Output: [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]