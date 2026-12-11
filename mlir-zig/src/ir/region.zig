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

    pub fn insertBlockBefore(self: *Self, before: Block, after: Block) Block {
        mlir.mlirRegionInsertOwnedBlockBefore(self.inner, before.inner, after.inner);

        return before;
    }

    pub fn insertBlockAfter(self: *Self, before: Block, after: Block) Block {
        mlir.mlirRegionInsertOwnedBlockAfter(self.inner, before.inner, after.inner);

        return after;
    }

    pub fn firstBlock(self: *Self) ?Block {
        const block = mlir.mlirRegionGetFirstBlock(self.inner);

        return if (block.ptr == null) null else .{ .inner = block };
    }

    pub fn deinit(self: *Self) void {
        mlir.mlirRegionDestroy(self.inner);
    }
};
