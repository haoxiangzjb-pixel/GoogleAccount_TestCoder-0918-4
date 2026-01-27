<?php
// Скрипт для обработки формы и сохранения данных в файл с случайным именем

// Проверяем, что форма отправлена методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    
    // Получаем данные из формы
    $name = isset($_POST['name']) ? trim($_POST['name']) : '';
    $email = isset($_POST['email']) ? trim($_POST['email']) : '';
    $message = isset($_POST['message']) ? trim($_POST['message']) : '';
    
    // Генерируем случайное имя файла
    $random_filename = uniqid('form_data_') . '.txt';
    
    // Формируем содержимое файла
    $content = "Дата: " . date('Y-m-d H:i:s') . "\n";
    $content .= "Имя: " . $name . "\n";
    $content .= "Email: " . $email . "\n";
    $content .= "Сообщение: " . $message . "\n";
    $content .= str_repeat('-', 50) . "\n\n";
    
    // Сохраняем данные в файл
    $file_path = __DIR__ . '/' . $random_filename;
    
    if (file_put_contents($file_path, $content)) {
        echo "Данные успешно сохранены в файл: " . htmlspecialchars($random_filename);
    } else {
        echo "Ошибка при сохранении данных в файл.";
    }
} else {
    echo "Форма не была отправлена.";
}
?>