# export_decomp.py
from ghidra.app.decompiler import DecompInterface
from ghidra.util.task import ConsoleTaskMonitor
import os

# Get the program
program = currentProgram
monitor = ConsoleTaskMonitor()

# Set up decompiler
decomplib = DecompInterface()
decomplib.openProgram(program)

# Output directory
# We use absolute path to be safe
out_dir = "/Users/mitch/.openclaw/workspace/hwh/decompiled/src"
if not os.path.exists(out_dir):
    os.makedirs(out_dir)

# Iterate functions
listing = program.getListing()
functions = listing.getFunctions(True)

print("Starting export to " + out_dir)

# Collect all code in one file for easier LLM processing? 
# The prompt says "export the decompiled C code". 
# Usually a single large file is better for global context, but individual files are better for modularity.
# I'll do both: individual files and maybe a master file if needed. 
# Let's stick to individual files for now as it's cleaner for git.

for func in functions:
    name = func.getName()
    entry = func.getEntryPoint()
    
    try:
        results = decomplib.decompileFunction(func, 0, monitor)
        if results.decompileCompleted():
            code = results.getDecompiledFunction().getC()
            
            # Sanitize filename
            safe_name = "".join([c for c in name if c.isalnum() or c in ('_','-')])
            # Prefix with address to sort them
            fname = os.path.join(out_dir, "{}_{}.c".format(entry, safe_name))
            
            with open(fname, "w") as f:
                f.write("/* Function: {} at {} */\n".format(name, entry))
                f.write(code)
                
            # print("Exported " + name)
    except Exception as e:
        print("Error exporting {}: {}".format(name, e))

print("Export complete.")
