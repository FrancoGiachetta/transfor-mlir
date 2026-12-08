const mlir = @import("mlir");
const context = @import("context.zig");

const Location = struct {
    inner: mlir.MlirLocation,

    const Self = @This();

    pub fn unknown(ctx: context.Context) Self {
        return .{ .inner = mlir.mlirLocationUnknownGet(ctx.inner) };
    }
};
