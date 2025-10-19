// Rust Ownership Demo
// This code demonstrates Rust's ownership system which prevents memory leaks
// and ensures memory safety without a garbage collector.

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s1 = String::from("hello");  // s1 owns the string data
        println!("s1: {}", s1);
        
        // When s1 goes out of scope here, the memory is automatically freed
    } // s1 goes out of scope and drop() is called
    
    // Example 2: Move semantics
    println!("\n=== Example 2: Move Semantics ===");
    {
        let s1 = String::from("hello");
        let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
        
        // The following line would cause a compile error:
        // println!("s1: {}", s1);  // Error: value borrowed here after move
        
        println!("s2: {}", s2);  // Only s2 is valid now
    }
    
    // Example 3: Clone (deep copy)
    println!("\n=== Example 3: Clone ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone();  // Creates a deep copy of the data
        
        println!("s1: {}", s1);  // Both s1 and s2 are valid
        println!("s2: {}", s2);
    }
    
    // Example 4: Ownership with functions
    println!("\n=== Example 4: Ownership and Functions ===");
    {
        let s = String::from("hello");
        let len = calculate_length(s);  // s is moved into the function
        
        // The following line would cause a compile error:
        // println!("The value of s is: {}", s);  // Error: value borrowed here after move
    }
    
    // Example 5: Borrowing (references)
    println!("\n=== Example 5: Borrowing ===");
    {
        let s = String::from("hello");
        let len = calculate_length_with_borrow(&s);  // s is borrowed, not moved
        
        // s is still valid here because it was only borrowed
        println!("The value of s is: {}", s);
        println!("The length of '{}' is {}.", s, len);
    }
    
    // Example 6: Mutable borrowing
    println!("\n=== Example 6: Mutable Borrowing ===");
    {
        let mut s = String::from("hello");
        println!("Before modification: {}", s);
        
        change_string(&mut s);  // Pass a mutable reference
        println!("After modification: {}", s);
    }
    
    // Example 7: Multiple immutable borrows vs mutable borrow
    println!("\n=== Example 7: Borrowing Rules ===");
    {
        let mut s = String::from("hello");
        
        let r1 = &s; // immutable borrow
        let r2 = &s; // immutable borrow
        println!("r1: {}, r2: {}", r1, r2); // Multiple immutable borrows are allowed
        
        let r3 = &mut s; // mutable borrow
        println!("r3: {}", r3); // Only one mutable borrow allowed, and no immutable borrows at the same time
    }
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()  // s is dropped at the end of this function
}

// Function that borrows a String (takes a reference)
fn calculate_length_with_borrow(s: &String) -> usize {
    s.len()  // s is not dropped because we only borrowed it
}

// Function that modifies a string through a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", world!");  // Append to the string
}