// Определяем структуру User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Сохраняем данные пользователя в файл со случайным именем
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};

    // Генерируем случайное имя файла на основе текущего времени
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время должна быть после эпохи UNIX")
        .as_nanos();
    
    let filename = format!("user_data_{}.txt", now);
    
    let mut file = File::create(&filename).expect("Не удалось создать файл");
    
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать в файл");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать в файл");
    
    println!("Данные пользователя сохранены в файл: {}", filename);
}