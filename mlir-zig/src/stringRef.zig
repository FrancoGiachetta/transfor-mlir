const mlir = @import("mlir");

pub const StringRef = struct {
    inner: mlir.MlirStringRef,

    const Self = @This();

    pub fn init(src: []const u8) Self {
        return .{ .inner = .{ .data = src.ptr, .length = src.len } };
    }
};
