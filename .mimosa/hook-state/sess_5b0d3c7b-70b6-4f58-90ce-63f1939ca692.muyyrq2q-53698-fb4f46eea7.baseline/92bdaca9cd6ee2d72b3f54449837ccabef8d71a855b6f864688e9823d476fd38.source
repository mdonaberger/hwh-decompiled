// Export all decompiled functions to a single C file
//@category Export
//@runtime Java

import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;
import ghidra.program.model.address.Address;
import java.io.FileWriter;
import java.io.PrintWriter;
import java.time.LocalDateTime;

public class ghidra_export_all extends GhidraScript {
    @Override
    public void run() throws Exception {
        // Determine output path from program name
        String progName = currentProgram.getName();
        String baseName = progName;
        // Strip common extensions
        if (baseName.toUpperCase().endsWith(".EXE") || baseName.toUpperCase().endsWith(".DLL")) {
            baseName = baseName.substring(0, baseName.lastIndexOf('.'));
        }
        String outputDir = System.getProperty("ghidra.export.dir", "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp");
        String outputPath = outputDir + "/" + baseName.toLowerCase() + "_raw.c";

        DecompInterface decomp = new DecompInterface();
        decomp.setOptions(new ghidra.app.decompiler.DecompileOptions());
        decomp.openProgram(currentProgram);

        PrintWriter writer = new PrintWriter(new FileWriter(outputPath));

        FunctionManager funcMgr = currentProgram.getFunctionManager();
        int totalFuncs = 0;
        int decompiled = 0;
        int failed = 0;

        // Count total
        for (Function func : funcMgr.getFunctions(true)) {
            totalFuncs++;
        }

        writer.println("// ============================================================");
        writer.println("// Ghidra Decompilation: " + progName);
        writer.println("// Exported: " + LocalDateTime.now().toString());
        writer.println("// Format: " + currentProgram.getExecutableFormat());
        writer.println("// Language: " + currentProgram.getLanguage().getLanguageID());
        writer.println("// Total functions: " + totalFuncs);
        writer.println("// ============================================================");
        writer.println();

        for (Function func : funcMgr.getFunctions(true)) {
            if (monitor.isCancelled()) break;

            String name = func.getName();
            String addr = func.getEntryPoint().toString();
            String segName = func.getEntryPoint().getAddressSpace().getName();

            writer.println("// -----------------------------------------------------------");
            writer.println("// Function: " + name);
            writer.println("// Address: " + addr);
            writer.println("// Segment: " + segName);
            writer.println("// Signature: " + func.getPrototypeString(false, false));
            writer.println("// Size: " + func.getBody().getNumAddresses() + " bytes");
            writer.println("// -----------------------------------------------------------");

            try {
                DecompileResults results = decomp.decompileFunction(func, 120, monitor);
                if (results.decompileCompleted()) {
                    String cCode = results.getDecompiledFunction().getC();
                    writer.println(cCode);
                    decompiled++;
                } else {
                    writer.println("// DECOMPILATION FAILED: " + results.getErrorMessage());
                    writer.println("// Attempting to show assembly reference...");
                    failed++;
                }
            } catch (Exception e) {
                writer.println("// DECOMPILATION ERROR: " + e.getMessage());
                failed++;
            }
            writer.println();

            // Progress
            if ((decompiled + failed) % 100 == 0) {
                println("Progress: " + (decompiled + failed) + "/" + totalFuncs + " (OK: " + decompiled + ", FAIL: " + failed + ")");
            }
        }

        // Summary
        writer.println("// ============================================================");
        writer.println("// SUMMARY");
        writer.println("// Total: " + totalFuncs);
        writer.println("// Decompiled: " + decompiled);
        writer.println("// Failed: " + failed);
        writer.println("// ============================================================");

        decomp.dispose();
        writer.close();

        println("Export complete: " + outputPath);
        println("Decompiled: " + decompiled + ", Failed: " + failed + ", Total: " + totalFuncs);
    }
}
