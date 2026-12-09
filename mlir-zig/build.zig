const std = @import("std");

pub fn build(b: *std.Build) anyerror!void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const llvm_prefix = b.option(
        []const u8,
        "llvm-prefix",
        "LLVM/MLIR installation prefix",
    ) orelse "/home/linuxbrew/.linuxbrew/opt/llvm@22";

    const include_dir = b.pathJoin(&.{ llvm_prefix, "include" });

    const bindings = [_]struct { name: []const u8, header: []const u8 }{
        .{ .name = "mlir", .header = "src/mlir_c.h" },
        .{ .name = "llvm", .header = "src/llvm_c.h" },
    };

    var imports: [bindings.len]std.Build.Module.Import = undefined;

    for (bindings, 0..) |binding, i| {
        const gen = b.addSystemCommand(&.{
            b.graph.zig_exe,
            "translate-c",
            "-I",
            include_dir,
        });
        gen.addFileArg(b.path(binding.header));

        // captureStdOut produces a file named "stdout" (no .zig extension).
        // A module root must be a .zig file, so copy it to a named file.
        const raw = gen.captureStdOut(.{});
        const root = b.addWriteFiles().addCopyFile(
            raw,
            b.fmt("{s}.zig", .{binding.name}),
        );

        imports[i] = .{
            .name = binding.name,
            .module = b.createModule(.{
                .root_source_file = root,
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

    // Type-check only. emit_object avoids linking, so you see the real
    // compile errors instead of a wall of undefined C symbols.
    const check = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/tests.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &imports,
            .link_libc = true,
        }),
        .emit_object = true,
    });

    const check_step = b.step("check", "Type-check without linking");
    check_step.dependOn(&check.step);
}
