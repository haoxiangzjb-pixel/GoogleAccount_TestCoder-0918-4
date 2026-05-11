const std = @import("std");

// Define um error set personalizado combinado com erros padrão do Zig
const MyError = error{
    InvalidInput,
    NotFound,
    PermissionDenied,
} || std.fs.File.OpenError || std.fmt.ParseIntError;

// Union enum que representa o resultado de uma operação:
// - .success contém o valor de sucesso (u32)
// - .failure contém o erro ocorrido
const Result = union(enum) {
    success: u32,
    failure: MyError,

    // Verifica se o resultado é um erro
    pub fn isError(self: Result) bool {
        return self == .failure;
    }

    // Retorna o valor de sucesso se existir, caso contrário null
    pub fn getValue(self: Result) ?u32 {
        return if (self == .success) self.success else null;
    }
};

// Função que processa um valor e retorna um Result (union enum)
fn processValue(input: []const u8) Result {
    if (input.len == 0) {
        return Result{ .failure = MyError.InvalidInput };
    }

    const value = std.fmt.parseInt(u32, input, 10) catch |err| {
        return switch (err) {
            error.InvalidCharacter => Result{ .failure = MyError.InvalidInput },
            error.Overflow => Result{ .failure = MyError.InvalidInput },
            else => Result{ .failure = err },
        };
    };

    if (value > 1000) {
        return Result{ .failure = MyError.PermissionDenied };
    }

    return Result{ .success = value * 2 };
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();

    // Teste 1: Input válido
    const test1 = processValue("50");
    try stdout.print("Teste 1 (input '50'): ", .{});
    switch (test1) {
        .success => |v| try stdout.print("Sucesso! Valor: {d}\n", .{v}),
        .failure => |err| try stdout.print("Erro: {}\n", .{err}),
    }

    // Teste 2: Input vazio (erro InvalidInput)
    const test2 = processValue("");
    try stdout.print("Teste 2 (input vazio): ", .{});
    switch (test2) {
        .success => |v| try stdout.print("Sucesso! Valor: {d}\n", .{v}),
        .failure => |err| try stdout.print("Erro: {}\n", .{err}),
    }

    // Teste 3: Input inválido (não numérico)
    const test3 = processValue("abc");
    try stdout.print("Teste 3 (input 'abc'): ", .{});
    switch (test3) {
        .success => |v| try stdout.print("Sucesso! Valor: {d}\n", .{v}),
        .failure => |err| try stdout.print("Erro: {}\n", .{err}),
    }

    // Teste 4: Valor muito alto (erro PermissionDenied)
    const test4 = processValue("2000");
    try stdout.print("Teste 4 (input '2000'): ", .{});
    switch (test4) {
        .success => |v| try stdout.print("Sucesso! Valor: {d}\n", .{v}),
        .failure => |err| try stdout.print("Erro: {}\n", .{err}),
    }

    // Demonstração do uso de catch com union enum
    try stdout.print("\n--- Usando catch para tratamento direto ---\n", .{});
    const result = processValue("100");
    const value = result match {
        .success => |v| v,
        .failure => |err| {
            try stdout.print("Capturado erro via match: {}\n", .{err});
            return 0;
        },
    };
    try stdout.print("Valor processado: {d}\n", .{value});
}
