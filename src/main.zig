const std = @import("std");
const transfor_mlir = @import("transfor_mlir");
const mlir = @import("mlir");

pub fn main(_: std.process.Init) !void {
    const ctx = mlir.mlirContextCreate();
    defer mlir.mlirContextDestroy(ctx);
    mlir.mlirContextLoadAllAvailableDialects(ctx);
}
