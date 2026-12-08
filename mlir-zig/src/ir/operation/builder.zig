const mlir = @import("mlir");
const location = @import("location.zig");

pub const OperationBuilderError = error{OperationBuild};

pub const OperationBuilder = struct {
    inner: mlir.MlirOperationState,

    const Self = @This();

    pub fn init(name: []const u8, loc: location.Location) Self {
        const op_name: mlir.MlirStringRef = .{ .data = name, .length = name.len };

        return .{ .inner = mlir.mlirOperationStateGet(op_name, loc.inner) };
    }

    pub fn add_operands(self: *Self, operands: []const mlir.MlirValue) Self {
        mlir.mlirOperationStateAddOperands(self, operands.len, operands);

        return self;
    }

    pub fn add_results(self: *Self, results: []const mlir.MlirType) Self {
        mlir.mlirOperationStateAddResults(self, results.len, results);

        return self;
    }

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
