const std = @import("std");

// Define um union enum para representar diferentes tipos de erros
const MyError = error{
    InvalidInput,
    NotFound,
    PermissionDenied,
} || std.fs.File.OpenError || std.fmt.ParseIntError;

// Union enum que pode conter um valor de sucesso ou um erro detalhado
const Result = union(enum) {
    success: u32,
    failure: MyError,

    pub fn isError(self: Result) bool {
        return self == .failure;
    }

    pub fn getValue(self: Result) ?u32 {
        return if (self == .success) self.success else null;
    }
};

// Função que retorna um Result usando tratamento de erros com union enum
fn processValue(input: []const u8) Result {
    if (input.len == 0) {
        return Result{ .failure = MyError.InvalidInput };
    }

    const value = std.fmt.parseInt(u32, input, 10) catch |err| {
        return Result{ .failure = @as(MyError, @errorCast(err)) };
    };

    if (value > 1000) {
        return Result{ .failure = MyError.PermissionDenied };
    }

    return Result{ .success = value * 2 };
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();

    // Testando diferentes cenários
    const test_cases = [_][]const u8{ "50", "abc", "", "2000" };

    for (test_cases) |case| {
        const result = processValue(case);

        try stdout.print("Input: '{s}' -> ", .{case});

        switch (result) {
            .success => |val| try stdout.print("Sucesso: {d}\n", .{val}),
            .failure => |err| {
                try stdout.print("Erro: ", .{});
                switch (err) {
                    MyError.InvalidInput => try stdout.print("Entrada inválida\n", .{}),
                    MyError.NotFound => try stdout.print("Não encontrado\n", .{}),
                    MyError.PermissionDenied => try stdout.print("Permissão negada (valor > 1000)\n", .{}),
                    else => try stdout.print("Erro desconhecido\n", .{}),
                }
            },
        }
    }

    try stdout.print("\nTratamento de erros com union enums em Zig demonstrado com sucesso!\n", .{});
}
