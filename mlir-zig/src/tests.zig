const std = @import("std");
const context = @import("context.zig");
const ir = @import("ir.zig");

test "analyze public API" {
    std.testing.refAllDecls(context.Context);
    std.testing.refAllDecls(ir.location.Location);
    std.testing.refAllDecls(ir.operation.Operation);
    std.testing.refAllDecls(ir.operation.builder.OperationBuilder);
    std.testing.refAllDecls(ir.module.Module);
    std.testing.refAllDecls(ir.block.Block);
    std.testing.refAllDecls(ir.region.Region);
}
