// Rust Ownership Demonstration
// This code shows how ownership works in Rust with examples

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error! s1 is no longer valid
    
    println!("s2: {}", s2);

    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5; // integers are Copy types, so they behave differently
    make_copy(x); // x is copied, not moved
    println!("x is still valid after function call: {}", x); // This works fine!

    // Example 3: Returning ownership
    println!("\n=== Example 3: Returning Ownership ===");
    let s4 = String::from("hello");
    let s5 = take_and_return_ownership(s4); // ownership is moved and then returned
    println!("s5: {}", s5);
    
    // Example 4: Borrowing
    println!("\n=== Example 4: Borrowing (References) ===");
    let s6 = String::from("rust");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here

    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7); // &mut s7 creates a mutable reference
    println!("After modification: {}", s7);

    // Example 6: Multiple immutable references or one mutable reference
    println!("\n=== Example 6: Borrowing Rules ===");
    let mut s8 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Mutable reference - only one allowed at a time
    let r3 = &mut s8;
    println!("r3: {}", r3);
    // After this point, r1 and r2 are no longer valid
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("This function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with Copy types (like integers)
fn make_copy(some_integer: i32) {
    println!("This function received a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 is Copy, nothing special happens
}

// Function that takes ownership and returns it
fn take_and_return_ownership(some_string: String) -> String {
    println!("Received ownership of: {}", some_string);
    some_string // returning the value, transferring ownership back
}

// Function that borrows a reference to a String
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
    // the reference goes out of scope, but the original value is not dropped
}

// Function that takes a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", world!"); // modify the original string through the mutable reference
}