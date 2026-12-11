const mlir = @import("mlir");

const operation = @This();

pub const builder = @import("operation/builder.zig");

pub const OperationError = error{ResultPositionOutOfBounds};

pub const Operation = struct {
    inner: mlir.MlirOperation,

    const Self = @This();

    pub fn result(self: *const Self, position: usize) OperationError!mlir.MlirValue {
        if (self.resultsCount() > position) {
            return mlir.mlirOperationGetResult(self.inner, @intCast(position));
        } else {
            return OperationError.ResultPositionOutOfBounds;
        }
    }

    pub fn resultsCount(self: *const Self) usize {
        return @intCast(mlir.mlirOperationGetNumResults(self.inner));
    }
};
