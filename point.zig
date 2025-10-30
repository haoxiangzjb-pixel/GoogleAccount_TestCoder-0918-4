const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Конструктор для создания новой точки
    pub fn init(x_val: f64, y_val: f64) Point {
        return Point{ .x = x_val, .y = y_val };
    }
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    var point = Point.init(3.5, 7.2);
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var ts: std.posix.timespec = undefined;
        try std.posix.clock_gettime(std.posix.CLOCK.REALTIME, &ts);
        break :blk @as(u64, @truncate(ts.tv_sec * 1000000000 + ts.tv_nsec));
    });
    var rand = prng.random();
    
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Создаем случайное имя файла
    var filename = try std.ArrayList(u8).initCapacity(allocator, 20);
    defer filename.deinit();
    
    // Добавляем префикс
    try filename.appendSlice("point_data_");
    
    // Добавляем случайные символы
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    var i: usize = 0;
    while (i < 8) : (i += 1) {
        try filename.append(chars[rand.intRangeAtMost(usize, 0, chars.len - 1)]);
    }
    
    // Добавляем расширение
    try filename.appendSlice(".dat");
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename.items, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    print("Point data saved to file: {s}\n", .{filename.items});
}