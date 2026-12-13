const block = @This();

pub const blockArg = @import("block/blockArg.zig");
const mlir = @import("mlir");

const Location = @import("location.zig").Location;
const Operation = @import("operation.zig").Operation;
const OperationError = @import("operation.zig").OperationError;
const Region = @import("region.zig").Region;
const Type = @import("type.zig").Type;

pub const BlockError = error{ArgPositionOutOfBounds};

pub const Block = struct {
    inner: mlir.MlirBlock,

    const Self = @This();

    const Argument = struct { Type, Location };

    /// Create a block.
    pub fn init(comptime arguments: []const Argument) Self {
        var locs_raw: [arguments.len]mlir.MlirLocation = undefined;
        var tys_raw: [arguments.len]mlir.MlirType = undefined;

        inline for (arguments, 0..) |argument, idx| {
            const ty, const loc = argument;

            locs_raw[idx] = loc.inner;
            tys_raw[idx] = ty.inner;
        }

        return .{ .inner = if (arguments.len == 0)
            mlir.mlirBlockCreate(@intCast(arguments.len), null, null)
        else
            mlir.mlirBlockCreate(@intCast(arguments.len), &tys_raw, &locs_raw) };
    }

    pub fn from(raw: mlir.MlirBlock) Self {
        return .{ .inner = raw };
    }

    pub fn appendOperation(self: *Self, op: Operation) void {
        mlir.mlirBlockAppendOwnedOperation(self.inner, op.inner);
    }

    pub fn appendOperationResult(self: *Self, op: Operation) OperationError!mlir.MlirValue {
        self.appendOperation(op);

        return op.result(0);
    }

    pub fn insertOperation(self: *Self, position: isize, op: Operation) void {
        mlir.mlirBlockInsertOwnedOperation(self.inner, position, op.inner);
    }

    pub fn addArgument(self: *Self, @"type": Type, loc: Location) mlir.MlirValue {
        return mlir.mlirBlockAddArgument(self.inner, @"type".inner, loc.inner);
    }

    pub fn parentRegion(self: *const Self) ?Region {
        const reg = mlir.mlirBlockGetParentRegion(self.inner);

        return if (reg.ptr == null) null else .{ .inner = reg };
    }

    pub fn parentOperation(self: *const Self) ?Operation {
        const op = mlir.mlirBlockGetParentOperation(self.inner);

        return if (op.ptr == null) null else .{ .inner = op };
    }

    pub fn arg(self: *const Self, position: usize) BlockError!mlir.MlirValue {
        if (position >= self.argsCount()) {
            return BlockError.ArgPositionOutOfBounds;
        }

        return mlir.mlirBlockGetArgument(self.inner, @intCast(position));
    }

    pub fn argsCount(self: *const Self) usize {
        return @intCast(mlir.mlirBlockGetNumArguments(self.inner));
    }

    pub fn deinit(self: *Self) void {
        mlir.mlirBlockDestroy(self.inner);
    }
};
