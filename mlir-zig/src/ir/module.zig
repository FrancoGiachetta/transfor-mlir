const location = @import("location.zig");
const mlir = @import("mlir");

const Operation = @import("operation.zig");

pub const Module = struct {
    inner: mlir.MlirModule,

    const Self = @This();

    pub fn init(loc: location.Location) Self {
        return .{ .inner = mlir.mlirModuleCreateEmpty(loc.inner) };
    }

    pub fn asOpteration(self: *Self) Operation {
        return .{ .inner = mlir.mlirModuleGetOperation(self.inner) };
    }

    pub fn body(self: *Self) ?mlir.MlirBlock {
        return mlir.mlirModuleGetBody(self.inner);
    }

    pub fn fromOperation(op: Operation) ?Self {
        const mod = mlir.mlirModuleFromOperation(op);

        if (!mod.ptr) null else .{ .inner = mod };
    }

    pub fn deinit(self: *Self) void {
        mlir.mlirModuleDestroy(self.inner);
    }
};
