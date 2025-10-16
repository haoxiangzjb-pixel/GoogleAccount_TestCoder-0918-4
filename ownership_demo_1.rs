// Rust Ownership Demonstration

fn main() {
    // 1. Basic ownership: when a variable goes out of scope, its value is dropped
    {
        let s = String::from("hello"); // s is valid from this point forward
        println!("Value of s: {}", s);
        // s goes out of scope here and Rust calls drop() to free the memory
    } // s is no longer valid here

    // 2. Move semantics: assigning a variable to another transfers ownership
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error! s1 is no longer valid
    
    println!("Value of s2: {}", s2);

    // 3. Cloning: creating a deep copy to avoid moving ownership
    let s3 = String::from("world");
    let s4 = s3.clone(); // Creates a deep copy of the data
    
    println!("s3: {}, s4: {}", s3, s4); // Both are valid

    // 4. Functions and ownership
    let s5 = String::from("hello");
    takes_ownership(s5); // s5's value moves into the function
    
    let x = 5;
    makes_copy(x); // x would move, but i32 implements Copy, so it's copied instead
    println!("x is still valid after function call: {}", x);

    // 5. Returning values and scope
    let s6 = gives_ownership(); // Function returns ownership
    let s7 = String::from("world");
    let s8 = takes_and_gives_back(s7); // Function takes and returns ownership
    
    println!("s6: {}, s8: {}", s6, s8);

    // 6. References and borrowing
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // Pass reference, not ownership
    println!("The length of '{}' is {}.", s9, len); // s9 is still valid here

    // 7. Mutable references
    let mut s10 = String::from("hello");
    change(&mut s10); // Pass mutable reference
    println!("After change: {}", s10);

    // 8. Multiple mutable references not allowed in same scope
    // let r1 = &mut s10;
    // let r2 = &mut s10; // This would cause a compile error
    // println!("{}, {}", r1, r2);

    // 9. Dangling references (this function is commented out as it would cause a compile error)
    // let reference_to_nothing = dangle(); // This would be invalid
}

fn takes_ownership(some_string: String) {
    println!("Value received: {}", some_string);
} // some_string goes out of scope and drop() is called

fn makes_copy(some_integer: i32) {
    println!("Value received: {}", some_integer);
} // some_integer goes out of scope, but nothing special happens

fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // Return ownership of the string
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership of the parameter
}

fn calculate_length(s: &String) -> usize { // s is a reference to a String
    s.len() // We can use the reference just like the original value
} // s goes out of scope, but since it doesn't have ownership, nothing happens

fn change(some_string: &mut String) {
    some_string.push_str(", world"); // We can modify the value through a mutable reference
}

// This function would create a dangling reference, which Rust prevents at compile time
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s // s goes out of scope, so we'd be returning a reference to freed memory
// }