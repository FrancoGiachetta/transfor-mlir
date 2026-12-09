const mlir = @import("mlir");

const Location = @import("location.zig");
const Operation = @import("operation.zig");

const BlockError = error{ArgPositionOutOfBounds};

pub const Block = struct {
    inner: mlir.MlirBlock,

    const Self = @This();

    /// Create a block.
    pub fn init(arguments: []const mlir.MlirType, locations: []const Location) Self {
        var locs_raw: [locations.len]Location = undefined;

        for (locations, 0..) |loc, idx| {
            locs_raw[idx] = loc.inner;
        }

        const block = mlir.mlirBlockCreate(arguments.len, arguments, locs_raw);

        return .{ .inner = block };
    }

    pub fn appendOperation(self: *Self, operation: Operation) void {
        mlir.mlirBlockAppendOwnedOperation(self.inner, operation);
    }

    pub fn appendOperationResult(self: *Self, operation: Operation) mlir.MlirValue {
        self.append_operation(operation);

        return operation.result(0);
    }

    pub fn insertOperation(self: *Self, position: isize, operation: Operation) void {
        mlir.mlirBlockInsertOwnedOperation(self.inner, position, operation);
    }

    pub fn addArgument(self: *Self, @"type": mlir.MlirType, location: Location) mlir.MlirValue {
        const value = mlir.mlirBlockAddArgument(self.inner, @"type", location.inner);

        return value;
    }

    pub fn parentRegion(self: *Self) mlir.MlirRegion {
        const reg = mlir.mlirBlockGetParentRegion(self.inner);

        return if (!reg.ptr) null else reg;
    }

    pub fn parentOperation(self: *Self) ?Operation {
        const op = mlir.mlirBlockGetParentOperation(self.inner);

        return if (!op.ptr) null else .{ .inner = op };
    }

    pub fn arg(self: *Self, position: usize) BlockError!mlir.MlirValue {
        if (self.args_count() > position) {
            return mlir.mlirBlockGetArgument(self.inner, position);
        } else {
            return BlockError.ArgPositionOutOfBounds;
        }
    }

    pub fn argsCount(self: *Self) usize {
        return @intCast(mlir.mlirBlockGetNumArguments(self.inner));
    }

    pub fn deinit(self: *Self) void {
        mlir.mlirBlockDestroy(self.inner);
    }
};
