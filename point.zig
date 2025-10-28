const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Определяем структуру для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var random_name = try std.ArrayList(u8).initCapacity(allocator, 20);
    defer random_name.deinit();
    
    // Генерируем случайное имя файла
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.clock_gettime(.realtime, &seed);
        break :blk seed;
    });
    const random = prng.random();
    
    for (0..15) |_| {
        const c = chars[random.uintAtMost(usize, chars.len - 1)];
        random_name.appendAssumeCapacity(c);
    }
    random_name.appendAssumeCapacity('.');

    for (0..3) |_| {
        const c = chars[random.uintAtMost(usize, chars.len - 1)];
        random_name.appendAssumeCapacity(c);
    }
    
    // Открываем файл для записи
    const file_name = try std.fmt.allocPrint(allocator, "{s}", .{random_name.items});
    print("Сохраняем точку в файл: {s}\n", .{file_name});
    
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(try std.fmt.allocPrint(allocator, "Point(x: {}, y: {})", .{ point.x, point.y }));
    
    print("Точка успешно сохранена в файл {s}\n", .{file_name});
}