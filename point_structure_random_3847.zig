// Структура для хранения информации о точке в Zig
// Этот файл должен быть скомпилирован с помощью Zig компилятора

const std = @import("std");

// Определяем структуру Point
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() void {
    // Создаем экземпляр структуры Point
    var point = Point{ .x = 5.0, .y = 8.0 };
    
    // Выводим информацию о точке
    point.print();
    
    // Также сохраним информацию о точке в файл
    const file_content = try std.fmt.allocPrint(std.heap.page_allocator, 
        "Point coordinates:\nx: {}\ny: {}", .{ point.x, point.y });
    
    // Сохраняем в файл со случайным именем
    const output_file_name = "point_data_random_3847.txt";
    var file = std.fs.cwd().createFile(output_file_name, .{}) catch |err| {
        std.debug.print("Error creating file: {}\n", .{err});
        return;
    };
    defer file.close();
    
    file.writeAll(file_content) catch |err| {
        std.debug.print("Error writing to file: {}\n", .{err});
        return;
    };
    
    std.debug.print("Point data saved to {}\n", .{output_file_name});
}