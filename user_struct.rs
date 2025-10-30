use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::{distributions::Alphanumeric, Rng};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename: String = rand::thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let filename = format!("{}.txt", random_filename);
    
    // Сохраняем данные в файл
    let mut file = File::create(&filename)?;
    let user_data = format!("Name: {}, Age: {}", user.name, user.age);
    file.write_all(user_data.as_bytes())?;
    
    println!("User data saved to file: {}", filename);
    Ok(())
}