// Rust Ownership Demonstration
// This program shows the three main rules of Rust ownership

fn main() {
    // Rule 1: Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Rule 2: There can only be one owner at a time
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile-time error
    println!("s2: {}", s2);

    // Rule 3: When the owner goes out of scope, the value will be dropped
    {
        let s3 = String::from("world");
        println!("s3: {}", s3);
    } // s3 goes out of scope here and is dropped

    // Demonstrating ownership transfer with functions
    let s4 = String::from("ownership");
    let len = calculate_length(s4); // s4 is moved to the function
    // println!("s4: {}", s4); // This would cause a compile-time error
    println!("Length: {}", len);

    // Borrowing - allowing references to data without taking ownership
    let s5 = String::from("borrowing");
    let len2 = calculate_length_with_borrow(&s5); // &s5 creates a reference
    println!("s5: {}, length: {}", s5, len2); // s5 is still valid

    // Mutable borrowing
    let mut s6 = String::from("hello");
    change_string(&mut s6); // Pass a mutable reference
    println!("s6 after mutation: {}", s6);

    // Demonstrating slice - another example of borrowing
    let s7 = String::from("hello world");
    let word = first_word(&s7);
    println!("First word of '{}' is '{}'", s7, word);
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
} // s goes out of scope here and is dropped

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length_with_borrow(s: &String) -> usize {
    s.len()
} // s is just a reference, so nothing is dropped

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(", world!");
}

// Function that returns a string slice
fn first_word(s: &String) -> &str {
    let bytes = s.as_bytes();

    for (i, &item) in bytes.iter().enumerate() {
        if item == b' ' {
            return &s[0..i];
        }
    }

    &s[..]
}