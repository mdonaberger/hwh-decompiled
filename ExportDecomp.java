//ExportDecomp.java
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionIterator;
import ghidra.util.task.ConsoleTaskMonitor;
import java.io.File;
import java.io.FileWriter;
import java.io.PrintWriter;

public class ExportDecomp extends GhidraScript {
    @Override
    public void run() throws Exception {
        String outDir = "/Users/mitch/.openclaw/workspace/hwh/decompiled/src";
        File dir = new File(outDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }
        
        DecompInterface decomplib = new DecompInterface();
        decomplib.openProgram(currentProgram);
        ConsoleTaskMonitor monitor = new ConsoleTaskMonitor();
        
        FunctionIterator functions = currentProgram.getListing().getFunctions(true);
        println("Starting export to " + outDir);
        
        while (functions.hasNext()) {
            Function func = functions.next();
            if (monitor.isCancelled()) break;
            
            String name = func.getName();
            String entry = func.getEntryPoint().toString();
            
            try {
                DecompileResults results = decomplib.decompileFunction(func, 0, monitor);
                if (results.decompileCompleted()) {
                    String code = results.getDecompiledFunction().getC();
                    String safeName = name.replaceAll("[^a-zA-Z0-9_\\-]", "");
                    File file = new File(dir, entry + "_" + safeName + ".c");
                    
                    try (PrintWriter out = new PrintWriter(new FileWriter(file))) {
                        out.println("/* Function: " + name + " at " + entry + " */");
                        out.println(code);
                    }
                }
            } catch (Exception e) {
                printerr("Error exporting " + name + ": " + e.getMessage());
            }
        }
        println("Export complete.");
    }
}
