const mlir = @import("mlir");

const Error = @import("../root.zig").Error;
const Location = @import("location.zig").Location;
const Operation = @import("operation.zig").Operation;

pub const BlockError = error{ArgPositionOutOfBounds};

pub const Block = struct {
    inner: mlir.MlirBlock,

    const Self = @This();

    /// Create a block.
    pub fn init(comptime ARGSCOUNT: usize, arguments: []const struct { mlir.MlirType, Location }) Self {
        var locs_raw: [ARGSCOUNT]Location = undefined;
        var tys_raw: [ARGSCOUNT]Location = undefined;

        for (arguments, 0..) |argument, idx| {
            const ty, const loc = argument;

            locs_raw[idx] = loc.inner;
            tys_raw[idx] = ty.inner;
        }

        const block = mlir.mlirBlockCreate(arguments.len, tys_raw, locs_raw);

        return .{ .inner = block };
    }

    pub fn appendOperation(self: *Self, op: Operation) void {
        mlir.mlirBlockAppendOwnedOperation(self.inner, op.inner);
    }

    pub fn appendOperationResult(self: *Self, op: Operation) Error!mlir.MlirValue {
        self.appendOperation(op);

        return op.result(0);
    }

    pub fn insertOperation(self: *Self, position: isize, op: Operation) void {
        mlir.mlirBlockInsertOwnedOperation(self.inner, position, op.inner);
    }

    pub fn addArgument(self: *Self, @"type": mlir.MlirType, loc: Location) mlir.MlirValue {
        const value = mlir.mlirBlockAddArgument(self.inner, @"type", loc.inner);

        return value;
    }

    pub fn parentRegion(self: *Self) ?mlir.MlirRegion {
        const reg = mlir.mlirBlockGetParentRegion(self.inner);

        return if (reg.ptr == null) null else reg;
    }

    pub fn parentOperation(self: *Self) ?Operation {
        const op = mlir.mlirBlockGetParentOperation(self.inner);

        return if (op.ptr == null) null else .{ .inner = op };
    }

    pub fn arg(self: *Self, position: usize) Error!mlir.MlirValue {
        if (self.argsCount() > position) {
            return mlir.mlirBlockGetArgument(self.inner, @intCast(position));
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
