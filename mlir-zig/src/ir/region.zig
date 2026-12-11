const mlir = @import("mlir");

const Block = @import("block.zig").Block;

pub const Region = struct {
    inner: mlir.MlirRegion,

    const Self = @This();

    pub fn init() Self {
        return .{ .inner = mlir.mlirRegionCreate() };
    }

    pub fn appendBlock(self: *Self, block: Block) Block {
        mlir.mlirRegionAppendOwnedBlock(self.inner, block.inner);

        return block;
    }

    pub fn insertBlockBefore(self: *Self, reference: Block, block: Block) Block {
        mlir.mlirRegionInsertOwnedBlockBefore(self.inner, reference.inner, block.inner);

        return block;
    }

    pub fn insertBlockAfter(self: *Self, reference: Block, block: Block) Block {
        mlir.mlirRegionInsertOwnedBlockAfter(self.inner, reference.inner, block.inner);

        return block;
    }

    pub fn firstBlock(self: *const Self) ?Block {
        const block = mlir.mlirRegionGetFirstBlock(self.inner);

        return if (block.ptr == null) null else .{ .inner = block };
    }

    pub fn deinit(self: *Self) void {
        mlir.mlirRegionDestroy(self.inner);
    }
};
