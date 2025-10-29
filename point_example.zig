const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;
const File = std.fs.File;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    z: f64 = 0.0,  // по умолчанию z = 0
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d}, {d})\n", .{ self.x, self.y, self.z });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{ .x = 3.5, .y = 7.2, .z = 1.8 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var file_name: [20]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    for (&file_name) |*c| {
        c.* = charset[rand.uintAtMost(usize, charset.len - 1)];
    }
    
    // Добавляем расширение .txt
    var full_name = try std.fmt.allocPrint(std.heap.page_allocator, "data_{s}.txt", .{file_name[0..]});
    defer std.heap.page_allocator.free(full_name);
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(full_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, 
        "Point coordinates:\nX: {d}\nY: {d}\nZ: {d}\n", 
        .{ point.x, point.y, point.z }));
    
    print("Point data saved to file: {s}\n", .{full_name});
}