// Rust 所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经转移
    println!("s2 = {}", s2);

    // 2. 克隆（深拷贝）
    println!("\n=== 克隆（深拷贝） ===");
    let s3 = String::from("world");
    let s4 = s3.clone(); // 创建s3的深拷贝，s3和s4都有独立的数据
    println!("s3 = {}, s4 = {}", s3, s4);

    // 3. 函数中的所有权
    println!("\n=== 函数中的所有权 ===");
    let s5 = String::from("hello");
    takes_ownership(s5); // s5的所有权移动到函数内部
    // println!("{}", s5); // 这行会报错
    
    let x = 5;
    makes_copy(x); // 对于Copy类型的值，会进行复制而不是移动
    println!("x is still available: {}", x); // x仍然可用

    // 4. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s6 = gives_ownership(); // 函数返回值的所有权转移给s6
    println!("s6 = {}", s6);
    
    let s7 = String::from("hello");
    let s8 = takes_and_gives_back(s7); // 所有权转移后又返回
    println!("s8 = {}", s8);

    // 5. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // 通过引用借用s9，不转移所有权
    println!("The length of '{}' is {}.", s9, len); // s9仍然可用

    // 6. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s10 = String::from("hello");
    println!("Before change: {}", s10);
    change(&mut s10); // 通过可变引用修改字符串
    println!("After change: {}", s10);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数进行复制（适用于Copy类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以只是复制
}

// 函数返回所有权
fn gives_ownership() -> String {
    String::from("hello from function")
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回值的所有权转移给调用者
}

// 引用（借用）不转移所有权
fn calculate_length(s: &String) -> usize {
    s.len() // 使用引用，不拥有所有权
} // s在这里是引用，不拥有值，所以不会释放内存

// 可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}