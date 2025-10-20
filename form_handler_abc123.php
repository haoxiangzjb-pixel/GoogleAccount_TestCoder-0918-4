<?php
// Обработчик формы
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Пример обработки данных формы
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    
    // Простая валидация
    if (!empty($name) && !empty($email)) {
        // Здесь можно добавить сохранение в базу данных или отправку email
        echo "Данные успешно получены. Имя: " . $name . ", Email: " . $email;
    } else {
        echo "Пожалуйста, заполните все обязательные поля.";
    }
} else {
    echo "Метод запроса не поддерживается.";
}
?>