const mlir = @import("mlir");

pub const Value = struct {
    inner: mlir.MlirValue,

    const Self = @This();

    pub fn from(raw: mlir.MlirValue) Self {
        return .{ .inner = raw };
    }
};
