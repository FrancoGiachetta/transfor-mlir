const std = @import("std");

pub fn build(b: *std.Build) anyerror!void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const include_dir = "/home/linuxbrew/.linuxbrew/opt/llvm@22/include";

    const modules: []const struct { name: []const u8, header: []const u8 } = &.{
        .{ .name = "mlir", .header = "src/mlir_c.h" },
        .{ .name = "llvm", .header = "src/llvm_c.h" },
    };

    var imports: [modules.len]std.Build.Module.Import = undefined;

    for (modules, 0..) |m, i| {
        const gen = b.addSystemCommand(&.{
            "zig",               "translate-c",
            "-I" ++ include_dir, m.header,
        });
        const out = gen.captureStdOut(.{});

        // Install it to zig-out/mlir.zig (concrete path on disk)
        const install_file = try std.fmt.allocPrint(b.allocator, "{s}.zig", .{m.name});
        const install = b.addInstallFile(out, install_file);

        b.getInstallStep().dependOn(&install.step);
        b.allocator.free(install_file);

        imports[i] = .{
            .name = m.name,
            .module = b.createModule(.{
                .root_source_file = out,
                .target = target,
                .optimize = optimize,
                .link_libc = true,
            }),
        };
    }

    _ = b.addModule("mlir_zig", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &imports,
    });
}
