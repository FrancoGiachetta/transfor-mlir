const mlir = @import("mlir");

const Type = struct {
    inner: mlir.MlirType,

    const Self = @This();

    pub fn parse() Self {
        return .{};
    }
};
