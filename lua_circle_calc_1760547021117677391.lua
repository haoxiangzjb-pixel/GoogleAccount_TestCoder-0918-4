-- Функция для вычисления площади круга
function calculateCircleArea(radius)
    if radius < 0 then
        error("Радиус не может быть отрицательным")
    end
    local pi = math.pi
    return pi * radius * radius
end

-- Пример использования
local radius = 5
local area = calculateCircleArea(radius)
print("Площадь круга с радиусом " .. radius .. " равна " .. area)