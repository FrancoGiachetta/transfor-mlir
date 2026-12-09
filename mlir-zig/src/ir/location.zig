const mlir = @import("mlir");

const Context = @import("../context.zig").Context;

pub const Location = struct {
    inner: mlir.MlirLocation,

    const Self = @This();

    pub fn unknown(ctx: Context) Self {
        return .{ .inner = mlir.mlirLocationUnknownGet(ctx.inner) };
    }
};
