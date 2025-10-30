// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

const std = @import("std");

pub fn main() void {
    // Создаем экземпляр точки
    const myPoint = Point{ .x = 3.14, .y = 2.71 };
    
    // Выводим информацию о точке в стандартный вывод
    std.debug.print("Point coordinates: x = {d}, y = {d}\n", .{ myPoint.x, myPoint.y });
    
    // Сохраняем информацию в файл со случайным именем
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    const allocator = gpa.allocator();
    
    // Генерируем случайное имя файла
    var seed: u64 = 12345; // В реальном приложении использовался бы настоящий рандом
    const random_name = std.fmt.allocPrint(allocator, "point_data_{}.txt", .{seed}) catch "point_data.txt";
    
    // Создаем файл и записываем в него данные
    const file = std.fs.cwd().createFile(random_name, .{}) catch {
        std.debug.print("Could not create file, writing to stdout instead\n", .{});
        return;
    };
    defer file.close();
    
    file.writeAll("Point coordinates:\n") catch return;
    file.writeAll(std.fmt.allocPrint(allocator, "x = {d}\n", .{myPoint.x}) catch "x = error\n") catch return;
    file.writeAll(std.fmt.allocPrint(allocator, "y = {d}\n", .{myPoint.y}) catch "y = error\n") catch return;
    
    std.debug.print("Point data saved to file: {s}\n", .{random_name});
}