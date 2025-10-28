/// Структура пользователя с полями имя и возраст
#[derive(Debug, Clone, Serialize, Deserialize)]
struct User {
    name: String,
    age: u32,
}

// Пример использования:
// let user = User {
//     name: "Alice".to_string(),
//     age: 30,
// };