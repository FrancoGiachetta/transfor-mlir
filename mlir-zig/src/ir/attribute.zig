const mlir = @import("mlir");

const Context = @import("../context.zig").Context;
const StringRef = @import("../stringRef.zig").StringRef;

pub const Attribute = struct {
    inner: mlir.MlirAttribute,

    const Self = @This();

    pub fn parse(ctx: Context, src: []const u8) ?Self {
        const attr = mlir.mlirAttributeParseGet(ctx.inner, StringRef.init(src).inner);

        return if (attr.ptr == null) null else .{ .inner = attr };
    }
};
