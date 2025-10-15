// Определение структуры пользователя
pub struct User {
    pub name: String,
    pub age: u32,
}

// Реализация конструктора для структуры
impl User {
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = User::new("Александр".to_string(), 25);
        assert_eq!(user.name, "Александр");
        assert_eq!(user.age, 25);
    }
}