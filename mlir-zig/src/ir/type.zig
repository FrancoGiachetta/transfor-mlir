const mlir = @import("mlir");

const Context = @import("../context.zig").Context;
const StringRef = @import("../stringRef.zig").StringRef;

pub const Type = struct {
    inner: mlir.MlirType,

    const Self = @This();

    pub fn parse(ctx: Context, src: []const u8) ?Self {
        const ty = mlir.mlirTypeParseGet(ctx.inner, StringRef.init(src).inner);

        return if (ty == null) null else .{ .inner = ty };
    }
};
