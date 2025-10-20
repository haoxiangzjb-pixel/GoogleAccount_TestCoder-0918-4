// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
pub fn main() void {
    const my_point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерация случайного имени файла
    const std = @import("std");
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr("seed")));
    const random_num = prng.random().int(u32);
    const filename = std.fmt.allocPrint(std.heap.page_allocator, "point_data_{}.txt", .{random_num}) catch |err| {
        std.debug.print("Ошибка при генерации имени файла: {}\n", .{err});
        return;
    };
    defer std.heap.page_allocator.free(filename);
    
    // Вывод информации о точке в файл
    const file = std.fs.cwd().createFile(filename, .{}) catch |err| {
        std.debug.print("Ошибка при создании файла: {}\n", .{err});
        return;
    };
    defer file.close();
    
    const output = std.fmt.allocPrint(std.heap.page_allocator, "Point coordinates: x={d}, y={d}\n", .{ my_point.x, my_point.y }) catch |err| {
        std.debug.print("Ошибка при форматировании строки: {}\n", .{err});
        return;
    };
    defer std.heap.page_allocator.free(output);
    
    _ = file.writeAll(output) catch |err| {
        std.debug.print("Ошибка при записи в файл: {}\n", .{err});
        return;
    };
    
    std.debug.print("Данные точки сохранены в файл {s}.\n", .{filename});
}