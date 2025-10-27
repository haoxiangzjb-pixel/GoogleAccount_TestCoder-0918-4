function avg = computeMean(data)
    % Функция для вычисления среднего значения
    % Вход: data - вектор или матрица чисел
    % Выход: avg - среднее значение элементов
    
    if isempty(data)
        avg = NaN; % Возвращаем NaN, если массив пуст
        return;
    end
    
    avg = sum(data(:)) / numel(data); % Вычисляем среднее значение
end