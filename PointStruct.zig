// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
const std = @import("std");

pub fn main() void {
    // Создаем экземпляр точки
    const myPoint = Point{ .x = 3.14, .y = 2.71 };
    
    // Выводим информацию о точке
    std.debug.print("Point coordinates: x = {d}, y = {d}\n", .{ myPoint.x, myPoint.y });
}