const mlir = @import("mlir");
const location = @import("location.zig");

pub const OperationBuilderError = error{OperationBuild};

pub const OperationBuilder = struct {
    inner: mlir.MlirOperationState,

    const Self = @This();

    /// Creates an operation builder.
    pub fn init(name: []const u8, loc: location.Location) Self {
        const op_name: mlir.MlirStringRef = .{ .data = name, .length = name.len };

        return .{ .inner = mlir.mlirOperationStateGet(op_name, loc.inner) };
    }

    /// Adds operands.
    pub fn add_operands(self: *Self, operands: []const mlir.MlirValue) Self {
        mlir.mlirOperationStateAddOperands(self, operands.len, operands);

        return self;
    }

    /// Adds results.
    pub fn add_results(self: *Self, results: []const mlir.MlirType) Self {
        mlir.mlirOperationStateAddResults(self, results.len, results);

        return self;
    }

    /// Adds `N` regions.
    pub fn add_regions(self: *Self, comptime N: usize, regions: [N]mlir.MlirRegion) Self {
        mlir.mlirOperationStateAddOwnedRegions(self, N, regions);

        return self;
    }

    /// Adds attributes.
    pub fn add_attributes(self: *Self, attributes: []const @Tuple(&.{ mlir.MlirIdentifier, mlir.MlirAttribute })) Self {
        for (attributes) |a| {
            mlir.mlirOperationStateAddAttributes(self, 1, mlir.mlirNamedAttributeGet(a[0], a[1]));
        }

        return self;
    }

    /// Builds the operation.
    pub fn build(self: *Self) OperationBuilderError!mlir.MlirOperation {
        const op = mlir.mlirOperationCreate(self.inner);

        if (!op) {
            return OperationBuilderError.OperationBuild;
        } else {
            return op;
        }
    }

    pub fn deinit(self: *Self) void {
        mlir.mlirOperationState(self.inner);
    }
};
