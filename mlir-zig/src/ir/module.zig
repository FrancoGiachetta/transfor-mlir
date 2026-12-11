const location = @import("location.zig");
const mlir = @import("mlir");

const Operation = @import("operation.zig").Operation;
const Block = @import("block.zig").Block;

pub const Module = struct {
    inner: mlir.MlirModule,

    const Self = @This();

    pub fn init(loc: location.Location) Self {
        return .{ .inner = mlir.mlirModuleCreateEmpty(loc.inner) };
    }

    pub fn asOperation(self: *const Self) Operation {
        return .{ .inner = mlir.mlirModuleGetOperation(self.inner) };
    }

    pub fn body(self: *const Self) ?Block {
        const block = mlir.mlirModuleGetBody(self.inner);

        return if (block.ptr == null) null else .{ .inner = block };
    }

    pub fn fromOperation(op: Operation) ?Self {
        const mod = mlir.mlirModuleFromOperation(op.inner);

        return if (mod.ptr == null) null else .{ .inner = mod };
    }

    pub fn deinit(self: *Self) void {
        mlir.mlirModuleDestroy(self.inner);
    }
};
