const std = @import("std");
const mlir_zig = @import("mlir_zig");
const llvm = @import("llvm");
const target = @import("target.zig");

const context = mlir_zig.context;
const module = mlir_zig.ir.module;
const region = mlir_zig.ir.region;
const block = mlir_zig.ir.block;
const location = mlir_zig.ir.location;
const operation = mlir_zig.ir.operation;

const MyModule = struct {
    inner: module.Module,

    const Self = @This();

    pub fn init(ctx: context.Context) MyModule {
        target.initializar_llvm();

        const target_triple = llvm.LLVMGetDefaultTargetTriple();
        const data_layout = target.get_data_layout();
        var reg = region.Region.init();

        defer {
            llvm.LLVMDisposeMessage(target_triple);
            llvm.LLVMDisposeMessage(data_layout);
            reg.deinit();
            ctx.deinit();
        }

        const loc = location.Location.unknown(ctx);
        reg.appendBlock(block.Block.init(.{}, .{}));

        const op = operation.builder.OperationBuilder.init("builtin.module", loc).addAttributes(.{ .{ mlir.mlirIdentifierGet(ctx, "llvm.target_triple"), mlir.mlirStringAttrGet(target_triple) }, .{ mlir.mlirIdentifierGet(ctx, "llvm.data_layout"), mlir.mlirStringAttrGet(data_layout) } }).add_regions(1, .{reg}).build();

        return module.Module.fromOperation(op);
    }

    // pub fn populate_module(self: *Self, ctx: mlir.struct_MlirContext) void {
    //     const loc = mlir.mlirLocationUnknownGet(ctx);

    //     var region = mlir.mlirRegionCreate();

    //     region.mlirRegionAppendOwnedBlock(mlir.mlirBlockCreate(0, null, null));
    // }
};
