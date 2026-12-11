pub const mlir = @import("mlir");

pub const context = @import("context.zig");
pub const ir = @import("ir.zig");

pub const Error = ir.operation.OperationError || ir.block.BlockError;
