// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

const std = @import("std");

pub fn main() !void {
    // Создаем экземпляр точки
    const myPoint = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var random_name_buffer: [64]u8 = undefined;
    const random_name = try std.fmt.bufPrint(&random_name_buffer, "point_output_{}.txt", .{std.time.milliTimestamp()});
    
    // Создаем файл и записываем в него данные точки
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Форматируем и записываем данные точки в файл
    try file.writeAll("Point coordinates:\n");
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "x = {d:.2}\n", .{myPoint.x}));
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "y = {d:.2}\n", .{myPoint.y}));
    
    std.debug.print("Point data saved to file: {s}\n", .{random_name});
}