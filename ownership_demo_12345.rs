// Rust Ownership Demo
// This code demonstrates the fundamental concept of ownership in Rust

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After moving s1 to s2, s1 is no longer valid\n");

    // 2. Ownership with functions
    println!("2. Ownership with functions:");
    let s3 = String::from("world");
    println!("Before function call - s3 = {}", s3);
    
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile error!
    
    let x = 5; // Integer types implement Copy trait
    println!("Before function call - x = {}", x);
    make_copy(x); // x is copied, not moved
    println!("After function call - x = {} (still valid)\n", x);

    // 3. Returning values and ownership
    println!("3. Returning values and ownership:");
    let s4 = String::from("hello");
    println!("Original s4 = {}", s4);
    
    let s5 = takes_and_gives_back(s4); // s4 is moved to function, function returns ownership to s5
    println!("After function call, s5 = {}\n", s5);

    // 4. References and borrowing
    println!("4. References and borrowing:");
    let s6 = String::from("Rust");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.\n", s6, len); // s6 is still valid here

    // 5. Mutable references
    println!("5. Mutable references:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: {}", s7);
    change(&mut s7); // Pass mutable reference
    println!("After mutation: {}\n", s7);

    // 6. Multiple immutable references OR one mutable reference (but not both)
    println!("6. Reference borrowing rules:");
    let mut s8 = String::from("test");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now we can create a mutable reference (after immutable refs are done)
    let r3 = &mut s8;
    println!("r3 (mutable): {}", r3);
    println!();
    
    // 7. Dangling references prevention
    println!("7. Dangling reference prevention:");
    let reference_to_nothing = dangle();
    println!("Returned string: {}", reference_to_nothing);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not move) because i32 implements Copy trait
fn make_copy(some_integer: i32) {
    println!("Received a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but nothing special happens (Copy trait)
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string is returned, ownership is transferred back
}

// Function that takes a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
    // No drop happens here since we don't own the value
}

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// Function that would create a dangling reference if it returned &String
// Instead, it returns the String directly
fn dangle() -> String {
    let s = String::from("hello");
    // &s  // This would be a dangling reference
    s // Return the owned String instead
}