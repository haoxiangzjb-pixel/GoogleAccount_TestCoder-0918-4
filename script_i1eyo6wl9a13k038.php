<?php
// Проверяем, была ли отправлена форма методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Массив для хранения обработанных данных
    $formData = [];
    
    // Обрабатываем все поля формы
    foreach ($_POST as $key => $value) {
        // Экранируем HTML-символы для безопасности
        if (is_array($value)) {
            $formData[$key] = array_map('htmlspecialchars', $value);
        } else {
            $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Пример сохранения данных в файл (можно изменить путь по необходимости)
    $logFile = 'form_data.txt';
    $timestamp = date('Y-m-d H:i:s');
    $logEntry = "[$timestamp] Form submission: " . json_encode($formData) . "\n";
    
    // Записываем данные в файл
    file_put_contents($logFile, $logEntry, FILE_APPEND | LOCK_EX);
    
    // Отправляем ответ пользователю
    echo "Форма успешно обработана. Данные сохранены.";
} else {
    // Если форма не отправлялась методом POST, выводим сообщение
    http_response_code(405); // Method Not Allowed
    echo "Данный ресурс принимает только POST-запросы.";
}
?>