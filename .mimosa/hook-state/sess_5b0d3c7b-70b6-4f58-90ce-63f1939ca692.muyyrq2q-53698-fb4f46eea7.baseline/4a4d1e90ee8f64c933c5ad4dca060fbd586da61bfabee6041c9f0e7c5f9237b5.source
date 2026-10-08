// Export all decompiled functions to C file
//@category Export

import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;
import java.io.FileWriter;
import java.io.PrintWriter;

public class ExportDecompiled extends GhidraScript {
    @Override
    public void run() throws Exception {
        DecompInterface decomp = new DecompInterface();
        decomp.openProgram(currentProgram);
        
        String outputPath = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/unlock_ghidra_decompiled.c";
        PrintWriter writer = new PrintWriter(new FileWriter(outputPath));
        
        FunctionManager funcMgr = currentProgram.getFunctionManager();
        Function[] functions = funcMgr.getFunctions(true);
        
        writer.println("// Decompiled output from unlock.exe (Win16 NE)");
        writer.println("// Total functions: " + functions.length);
        writer.println();
        
        for (Function func : functions) {
            if (monitor.isCancelled()) break;
            
            String name = func.getName();
            String addr = func.getEntryPoint().toString();
            
            writer.println("// Function: " + name + " at " + addr);
            writer.println("// Segment: " + func.getEntryPoint().getAddressSpace().getName());
            
            DecompileResults results = decomp.decompileFunction(func, 60, monitor);
            if (results.decompileCompleted()) {
                writer.println(results.getDecompiledFunction().getC());
            } else {
                writer.println("// DECOMPILATION FAILED: " + results.getErrorMessage());
            }
            writer.println();
        }
        
        decomp.dispose();
        writer.close();
        println("Exported to: " + outputPath);
    }
}
