const mlir = @import("mlir");

pub const Context = struct {
    inner: mlir.MlirContext,

    const Self = @This();

    pub fn init() Self {
        return .{ .inner = mlir.mlirContextCreate() };
    }

    pub fn deinit(self: *Self) void {
        mlir.mlirContextDestroy(self.inner);
    }
};
