const mlir = @import("mlir");

const operation = @This();

pub const builder = @import("operation/builder.zig");

pub const Operation = struct {
    inner: mlir.MlirOperation,

    const Self = @This();

    pub fn init() Self {}
};
