const mlir = @import("mlir");
const location = @import("location.zig");

pub const Module = struct {
    inner: mlir.MlirModule,

    const Self = @This();

    pub fn init(loc: location.Location) Self {
        return .{ .inner = mlir.mlirModuleCreateEmpty(loc.inner) };
    }

    pub fn as_opt(self: *Self) mlir.MlirOperation {
        return mlir.mlirModuleGetOperation(self.inner);
    }

    pub fn body(self: *Self) ?mlir.MlirBlock {
        return mlir.mlirModuleGetBody(self.inner);
    }

    pub fn deinit(self: *Self) void {
        mlir.mlirModuleDestroy(self.inner);
    }
};
