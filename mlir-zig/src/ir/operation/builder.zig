const mlir = @import("mlir");
const location = @import("../location.zig");

const Operation = @import("../operation.zig").Operation;

pub const OperationBuilder = struct {
    inner: mlir.MlirOperationState,

    const Self = @This();

    /// Creates an operation builder.
    pub fn init(name: []const u8, loc: location.Location) Self {
        const op_name: mlir.MlirStringRef = .{ .data = name.ptr, .length = name.len };

        return .{ .inner = mlir.mlirOperationStateGet(op_name, loc.inner) };
    }

    /// Adds operands.
    pub fn addOperands(self: *Self, operands: []const mlir.MlirValue) *Self {
        mlir.mlirOperationStateAddOperands(&self.inner, @intCast(operands.len), operands.ptr);

        return self;
    }

    /// Adds results.
    pub fn addResults(self: *Self, results: []const mlir.MlirType) *Self {
        mlir.mlirOperationStateAddResults(&self.inner, @intCast(results.len), results.ptr);

        return self;
    }

    /// Adds `N` regions.
    pub fn addRegions(self: *Self, comptime N: usize, regions: [N]mlir.MlirRegion) *Self {
        mlir.mlirOperationStateAddOwnedRegions(&self.inner, N, &regions);

        return self;
    }

    /// Adds attributes.
    pub fn addAttributes(self: *Self, attributes: []const struct { mlir.MlirIdentifier, mlir.MlirAttribute }) *Self {
        for (attributes) |a| {
            mlir.mlirOperationStateAddAttributes(&self.inner, 1, &mlir.mlirNamedAttributeGet(a[0], a[1]));
        }

        return self;
    }

    /// Builds the operation.
    pub fn build(self: *Self) ?Operation {
        const op = mlir.mlirOperationCreate(&self.inner);

        return if (op.ptr == null) null else .{ .inner = op };
    }
};
