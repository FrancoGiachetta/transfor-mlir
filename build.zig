const std = @import("std");
const Translator = @import("translate_c").Translator;

const mlir_path = "/home/linuxbrew/.linuxbrew/opt/llvm@22/include";

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Run zig translate-c and capture stdout
    const gen = b.addSystemCommand(&.{
        "zig",                                              "translate-c",
        "-I/home/linuxbrew/.linuxbrew/opt/llvm@22/include", "src/mlir_c.h",
    });
    const translated = gen.captureStdOut(.{});

    // Install it to zig-out/mlir.zig (concrete path on disk)
    const install = b.addInstallFile(translated, "mlir.zig");
    b.getInstallStep().dependOn(&install.step);

    // Use the translated file as a module
    const mlir_mod = b.createModule(.{
        .root_source_file = translated,
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });

    const mod = b.createModule(.{
        .root_source_file = b.path("src/main.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .imports = &.{.{ .name = "mlir", .module = mlir_mod }},
    });

    const exe = b.addExecutable(.{ .name = "transfor_mlir", .root_module = mod });

    b.installArtifact(exe);

    const run_step = b.step("run", "Run the app");
    const run_cmd = b.addRunArtifact(exe);

    run_step.dependOn(&run_cmd.step);
    run_cmd.step.dependOn(b.getInstallStep());
    run_cmd.addPassthruArgs();
}
