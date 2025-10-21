const std = @import("std");

pub fn build(b: *std.Build) void {
    // Standard target options allows the person running `zig build` to choose
    // what target to build for. Here we do not override the defaults, which
    // means any target is allowed, and the default is native. Other options
    // for restricting supported target set are available.
    const target = b.standardTargetOptions(.{});

    // Standard optimization options allow the person running `zig build` to select
    // between Debug, ReleaseSafe, ReleaseFast, and ReleaseSmall. Here we do not
    // override the defaults, which means the options are Debug and ReleaseFast.
    const optimize = b.standardOptimizeOption(.{});

    // Create a new executable for our simple program
    const exe = b.addExecutable(.{
        .name = "hello",
        .root_source_file = b.path("hello.zig"),
        .target = target,
        .optimize = optimize,
    });

    // Add the executable as a step to the build
    b.installArtifact(exe);

    // Create a run step for the executable
    const run_cmd = b.addRunArtifact(exe);

    // Add a step to run the program
    const run_step = b.step("run", "Run the program");
    run_step.dependOn(&run_cmd.step);

    // This allows the user to run `zig build run` to run the program
}