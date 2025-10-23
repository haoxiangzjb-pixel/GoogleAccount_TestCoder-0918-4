// Rust Ownership Demonstration

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile-time error:
    // println!("{}, world!", s1);
    
    println!("s2 = {}", s2);
    
    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("hello");
    takes_ownership(s3);  // s3's value is moved into the function
    
    // s3 is no longer valid here
    let x = 5;
    makes_copy(x);  // x would be copied (i32 implements Copy trait)
    
    println!("x is still valid: {}", x);  // This works because i32 implements Copy
    
    // Example 3: Returning ownership
    println!("\n=== Example 3: Returning Ownership ===");
    let s4 = String::from("hello");
    let (s5, len) = calculate_length(s4);
    println!("The length of '{}' is {}.", s5, len);
    
    // Example 4: Borrowing (using references)
    println!("\n=== Example 4: Borrowing (References) ===");
    let s6 = String::from("hello");
    let len = calculate_length_ref(&s6);  // Borrow s6 without taking ownership
    println!("The length of '{}' is {}.", s6, len);  // s6 is still valid
    
    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7);  // Mutable borrow
    println!("After change: {}", s7);
    
    // Example 6: Preventing multiple mutable borrows
    println!("\n=== Example 6: Borrowing Rules ===");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8;  // First mutable borrow
        println!("Inside scope with mutable borrow: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &s8;  // Now we can create an immutable borrow
    let r3 = &s8;  // Multiple immutable borrows are allowed
    println!("r2: {}, r3: {}", r2, r3);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that takes ownership and returns ownership
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len();
    (s, length)  // Return both the String and its length
}

// Function that uses a reference (borrowing)
fn calculate_length_ref(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}