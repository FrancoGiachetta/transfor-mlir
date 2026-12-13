const mlir = @import("mlir");

const Location = @import("../location.zig").Location;
const Operation = @import("../operation.zig").Operation;
const Region = @import("../region.zig").Region;
const Type = @import("../type.zig").Type;
const StringRef = @import("../../stringRef.zig").StringRef;

pub const OperationBuilder = struct {
    inner: mlir.MlirOperationState,

    const Self = @This();

    /// Creates an operation builder.
    pub fn init(name: []const u8, loc: Location) Self {
        return .{ .inner = mlir.mlirOperationStateGet(StringRef.init(name).inner, loc.inner) };
    }

    /// Adds operands.
    pub fn addOperands(self: *Self, operands: []const mlir.MlirValue) *Self {
        mlir.mlirOperationStateAddOperands(&self.inner, @intCast(operands.len), operands.ptr);

        return self;
    }

    /// Adds results.
    pub fn addResults(self: *Self, comptime results: []const Type) *Self {
        var raw_tys: [results.len]mlir.MlirType = undefined;

        inline for (results, 0..) |ty, idx| {
            raw_tys[idx] = ty.inner;
        }

        mlir.mlirOperationStateAddResults(&self.inner, @intCast(results.len), raw_tys.ptr);

        return self;
    }

    /// Adds `N` regions.
    pub fn addRegions(self: *Self, comptime regions: []const Region) *Self {
        var raw_regions: [regions.len]mlir.MlirType = undefined;

        inline for (regions, 0..) |ty, idx| {
            raw_regions[idx] = ty.inner;
        }
        mlir.mlirOperationStateAddOwnedRegions(&self.inner, @intCast(regions.len), raw_regions.ptr);

        return self;
    }

    /// Adds attributes.
    pub fn addAttributes(self: *Self, attributes: []const mlir.MlirNamedAttribute) *Self {
        mlir.mlirOperationStateAddAttributes(&self.inner, @intCast(attributes.len), attributes.ptr);

        return self;
    }

    /// Builds the operation.
    pub fn build(self: *Self) ?Operation {
        const op = mlir.mlirOperationCreate(&self.inner);

        return if (op.ptr == null) null else .{ .inner = op };
    }
};
