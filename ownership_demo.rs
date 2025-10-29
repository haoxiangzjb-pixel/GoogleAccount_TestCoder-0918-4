fn main() {
    // 演示Rust的所有权概念
    println!("=== Rust所有权概念演示 ===");

    // 1. 基本所有权转移
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 2. 克隆（深拷贝）
    let s3 = String::from("world");
    let s4 = s3.clone();  // 创建s3的深拷贝，s3和s4都有效
    println!("s3: {}, s4: {}", s3, s4);

    // 3. 函数参数的所有权
    let s5 = String::from("ownership");
    take_ownership(s5);  // s5的所有权被转移到函数中
    // println!("{}", s5);  // 这行会报错

    let x = 5;
    make_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x is still valid: {}", x);  // 这行可以正常执行

    // 4. 返回值的所有权
    let s6 = gives_ownership();  // 函数返回值的所有权被转移给s6
    let s7 = String::from("returned");
    let s8 = takes_and_gives_back(s7);  // 所有权被转移然后返回
    println!("s6: {}, s8: {}", s6, s8);

    // 5. 引用和借用
    let s9 = String::from("hello");
    let len = calculate_length(&s9);  // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s9, len);

    // 6. 可变引用
    let mut s10 = String::from("hello");
    change(&mut s10);  // 传递可变引用
    println!("After change: {}", s10);
}

// 函数获取字符串的所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数处理Copy类型的值
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但它是Copy类型，所以没有问题
}

// 函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回值的所有权被转移到调用者
}

// 函数接收String的所有权并返回它
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权给调用者
}

// 函数接收引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 使用引用访问值，不获取所有权
}  // 引用离开作用域，但不丢弃引用指向的值

// 函数修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // 修改引用指向的值
}