// const mlir = @import("mlir");
// const llvm = @import("llvm");
// const target = @import("target.zig");

// const MyModule = struct {
//     const Self = @This();

//     inner: mlir.struct_MlirModule,

//     pub fn init(ctx: mlir.struct_MlirContext) MyModule {
//         target.initializar_llvm();

//         const target_triple = llvm.LLVMGetDefaultTargetTriple();
//         const data_layout = target.get_data_layout();

//         defer {
//             llvm.LLVMDisposeMessage(target_triple);
//             llvm.LLVMDisposeMessage(data_layout);
//         }

//         var region = mlir.mlirRegionCreate();

//         region.mlirRegionAppendOwnedBlock(mlir.mlirBlockCreate(0, null, null));

//         var op_builder = mlir.mlirOperationStateGet("builtin.module", mlir.mlirLocationUnknownGet(ctx));

//         for (0..1) |_| {
//             op_builder.mlirOperationStateAddAttributes(2, &.{ mlir.mlirNamedAttributeGet(mlir.mlirIdentifierGet(ctx, "llvm.target_triple"), mlir.mlirStringAttrGet(target_triple)), mlir.mlirNamedAttributeGet(mlir.mlirIdentifierGet(ctx, "llvm.data_layout"), mlir.mlirStringAttrGet(data_layout)) });
//         }

//         op_builder.mlirOperationStateAddOwnedRegions(1, .{region});
//         const op = op_builder.mlirOperationCreate();

//         return MyModule{ .inner = mlir.mlirModuleFromOperation(op) };
//     }

//     pub fn populate_module(self: *Self, ctx: mlir.struct_MlirContext) void {
//         const loc = mlir.mlirLocationUnknownGet(ctx);

//         var region = mlir.mlirRegionCreate();

//         region.mlirRegionAppendOwnedBlock(mlir.mlirBlockCreate(0, null, null));

        
//     }
// };
