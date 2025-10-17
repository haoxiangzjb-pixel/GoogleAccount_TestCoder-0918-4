// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Функция для сохранения точки в файл
pub fn savePointToFile(point: Point, filename: []const u8) !void {
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    const writer = file.writer();
    try writer.print("Point({d}, {d})", .{ point.x, point.y });
}

// Пример использования
const std = @import("std");

pub fn main() !void {
    const myPoint = Point{ .x = 3.5, .y = 7.2 };
    try savePointToFile(myPoint, "random_point_data.txt");
    std.debug.print("Point saved to file\\n");
}