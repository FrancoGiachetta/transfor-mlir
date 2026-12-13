const mlir = @import("mlir");

const Block = @import("../block.zig").Block;
const Location = @import("../location.zig").Location;
const Type = @import("../type.zig").Type;
const Value = @import("../value.zig").Value;

pub const blockArg = struct {
    inner: Value,

    const Self = @This();

    pub fn from(raw: mlir.MlirValue) Self {
        return .{ .inner = .{ .inner = raw } };
    }

    pub fn argNumber(self: *const Self) usize {
        return @intCast(mlir.mlirBlockArgumentGetArgNumber(self.inner.inner));
    }

    pub fn getOwner(self: *const Self) Block {
        return Block.from(mlir.mlirBlockArgumentGetOwner(self.inner.inner));
    }

    pub fn setType(self: Self, @"type": Type) void {
        mlir.mlirBlockArgumentSetType(self.inner.inner, @"type".inner);
    }

    pub fn setLocation(self: Self, loc: Location) void {
        mlir.mlirBlockArgumentSetLocation(self.inner.inner, loc.inner);
    }
};
