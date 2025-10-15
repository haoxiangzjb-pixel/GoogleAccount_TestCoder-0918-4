use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};

// Определение структуры пользователя
#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };

    // Сохранение структуры в файл в формате JSON
    let serialized_user = serde_json::to_string(&user).unwrap();
    let mut file = File::create("user_data.json").unwrap();
    file.write_all(serialized_user.as_bytes()).unwrap();

    println!("Структура пользователя сохранена в файл user_data.json");
    println!("Данные: {:?}", user);
}