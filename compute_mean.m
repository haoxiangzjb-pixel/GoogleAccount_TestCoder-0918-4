function result = compute_mean(data)
% COMPUTE_MEAN Вычисляет среднее значение одномерного массива данных.
% Вход:
%   data - вектор (одномерный массив) числовых значений.
% Выход:
%   result - среднее значение элементов вектора data.

    if isempty(data)
        error('Входной вектор пуст.');
    end
    
    result = sum(data) / length(data);
end