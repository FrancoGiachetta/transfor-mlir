const llvm = @import("llvm");

pub fn initializar_llvm() void {
    llvm.LLVMInitializeAllTargets();
    llvm.LLVMInitializeAllTargetInfos();
    llvm.LLVMInitializeAllTargetMCs();
    llvm.LLVMInitializeAllAsmPrinters();
}

pub fn get_data_layout() []u8 {
    const machine = create_machine();

    const data_layout = llvm.LLVMCreateTargetDataLayout(machine);
    const data_layout_str = llvm.LLVMCopyStringRepOfTargetData(data_layout);

    llvm.LLVMDisposeTargetData(data_layout);
    llvm.LLVMDisposeTargetMachine(machine);

    return data_layout_str;
}

pub fn create_machine() llvm.LLVMTargetMachineRef {
    var error_buff: []u8 = null;
    const target: []u8 = null;

    const target_triple = llvm.LLVMGetDefaultTargetTriple();
    const target_cpu = llvm.LLVMGetHostCPUName();
    const target_cpu_features = llvm.LLVMGetHostCPUFeatures();

    defer {
        llvm.LLVMDisposeMessage(target);
        llvm.LLVMDisposeMessage(target_triple);
        llvm.LLVMDisposeMessage(target_cpu);
        llvm.LLVMDisposeMessage(target_cpu_features);
    }

    if (llvm.LLVMGetTargetFromTriple(target_triple, target, &error_buff) != 0) {
        llvm.LLVMDisposeMessage(error_buff);

        return; // TODO: return proper error Error
    }
    if (error_buff != null)
        llvm.LLVMDisposeMessage(error_buff);

    return llvm.LLVMCreateTargetMachine(target, target_triple, target_cpu, target_cpu_features, llvm.LLVMCodeGenLevelDefault, llvm.LLVMRelocDefault, llvm.LLVMCodeModelDefault);
}
