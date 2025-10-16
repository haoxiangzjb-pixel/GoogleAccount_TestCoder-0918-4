// Rust Ownership Demonstration

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 2. Function ownership transfer
    println!("\n=== Function Ownership Transfer ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5;
    make_copy(x); // x is copied (not moved) because i32 implements Copy trait
    println!("x is still valid after function call: {}", x);

    // 3. Returning values and ownership
    println!("\n=== Returning Values and Ownership ===");
    let s4 = String::from("hello");
    let (s5, len) = calculate_length(s4);
    println!("The length of '{}' is {}.", s5, len);

    // 4. Borrowing
    println!("\n=== Borrowing ===");
    let s6 = String::from("hello");
    let len2 = calculate_length_with_borrow(&s6); // Pass a reference
    println!("The length of '{}' is {}.", s6, len2); // s6 is still valid

    // 5. Mutable borrowing
    println!("\n=== Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7); // Pass a mutable reference
    println!("After modification: {}", s7);

    // 6. Demonstrating borrowing rules
    println!("\n=== Borrowing Rules ===");
    demonstrate_borrowing_rules();
}

// Function takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Taking ownership of: {}", some_string);
} // some_string goes out of scope and `drop` is called

// Function works with a copy (i32 implements Copy trait)
fn make_copy(some_integer: i32) {
    println!("Making a copy of: {}", some_integer);
} // some_integer goes out of scope, but nothing special happens

// Function takes ownership and returns ownership
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len();
    (s, length) // Return both the String and its length
}

// Function uses borrowing (reference) instead of taking ownership
fn calculate_length_with_borrow(s: &String) -> usize { // &String is a reference
    s.len()
} // s goes out of scope, but nothing happens since it doesn't have ownership

// Function modifies a string through a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!");
}

// Function to demonstrate borrowing rules
fn demonstrate_borrowing_rules() {
    let mut s = String::from("hello");

    // One mutable reference is allowed
    let r1 = &mut s;
    println!("Mutable borrow: {}", r1);

    // The mutable reference r1 is out of scope, so we can create a new one
    {
        let r2 = &mut s;
        println!("Another mutable borrow: {}", r2);
    } // r2 goes out of scope here

    // Now we can create immutable references
    let r3 = &s; // immutable reference
    let r4 = &s; // another immutable reference
    println!("Immutable borrows: {} and {}", r3, r4);

    // r3 and r4 are out of scope here, so we can create a mutable reference again
    let r5 = &mut s;
    println!("Mutable borrow again: {}", r5);
}