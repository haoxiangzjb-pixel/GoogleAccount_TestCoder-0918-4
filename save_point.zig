const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    // Создаем точку
    const point = Point{ .x = 3.5, .y = 7.2 };

    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.getrandom(std.mem.asBytes(&seed));
        break :blk seed;
    });
    const random_name = try std.fmt.allocPrint(allocator, "point_data_{}.txt", .{prng.random().int(u32)});

    // Сохраняем точку в файл
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();

    try file.writer().print("Point coordinates: x={}, y={}\n", .{ point.x, point.y });
    
    std.debug.print("Point saved to file: {s}\n", .{random_name});
}