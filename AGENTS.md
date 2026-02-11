# AGENTS.md - Hollywood High Decompiled Project

## Project Overview

This is a reverse engineering project for **Hollywood High** (c) 1996 Theatrix Interactive, Inc., a 16-bit Windows 3.10 educational application. The project contains Ghidra-decompiled C code exported from the original executable (NE format).

### Project Structure

```
hwh-decompiled/
├── decompiled/
│   ├── src/                    # Original decompiled C source files (1,271 files)
│   │   ├── 1000:0000_entry.c
│   │   ├── 1000:xxxx_FUN_1000_xxxx.c  # Function files
│   │   └── ...
│   ├── cpp_annotated/          # ✅ Annotated C++ with Windows knowledge (1,253 files) - COMPLETE
│   ├── cpp/                   # 🔄 LLM-refined C++ (in progress)
│   ├── ghidra_project.gpr      # Ghidra project file
│   ├── ghidra_project.rep/     # Ghidra repository
│   └── venv/                   # Python virtual environment
├── ExportDecomp.java           # Ghidra Java export script
├── export_decomp.py            # Ghidra Python export script
├── cleanup.py                  # DeepSeek-based code refinement script (old)
├── annotate_fast.py            # ✅ Fast annotation pipeline - RECOMMENDED
├── refine_decompiled.py        # 🔄 LLM-based refinement with DeepSeek Coder
├── test_model.py              # Model testing script
├── llm4decompile_pipeline.py  # LLM4Decompile integration (not suitable for 16-bit)
├── test.py                     # Simple test script (Jython)
├── bioclass.hhi                # Game data file (binary with embedded text)
├── demo.hhi                    # Game data file (binary)
├── hollywd.hlp                 # Help file (binary)
├── prefs.ini                   # Configuration
├── DeIsL1.isu                  # Installation file
├── AGENTS.md                   # This file - Agent guide
└── REFAINEMENT_SUMMARY.md      # Detailed summary of refinement work
```

## Essential Commands

### Code Annotation and Refinement (CURRENT - 2026-02-10)

**Fast Annotation Pipeline (RECOMMENDED):**
```bash
# Uses project venv
decompiled/venv/bin/python annotate_fast.py
```
- Processes all 1,253 non-stub functions in ~1 second
- Adds Windows 95-era knowledge annotations
- Preserves original code structure
- **NEW**: 150+ Windows API documentation entries
- **NEW**: Comprehensive segment analysis (1000, 1110, 1138, 11e0)
- **NEW**: Intelligent function descriptions based on address patterns
- Output: `decompiled/cpp_annotated/`

**LLM-Based Refinement (Slow but more sophisticated):**
```bash
/tmp/llm4decompile_venv/bin/python refine_decompiled.py
```
- Uses DeepSeek Coder 1.3B model
- Converts C to modern C++
- ~30-40 seconds per file
- Output: `decompiled/cpp/`

**Virtual Environment Setup:**
```bash
# Create venv with Python 3.9 (most compatible)
/opt/homebrew/bin/python3.9 -m venv /tmp/llm4decompile_venv

# Activate and install dependencies
source /tmp/llm4decompile_venv/bin/activate
pip install torch transformers tqdm loguru
```

### Exporting Decompiled Code

**From Ghidra (Java):**
- Open `ExportDecomp.java` in Ghidra Script Manager
- Run the script to export all decompiled functions to `decompiled/src/`

**From Ghidra (Python/Jython):**
```bash
# Run from within Ghidra's Python interpreter
# export_decomp.py
```

### Code Cleanup with DeepSeek

The `cleanup.py` script uses DeepSeek Coder 1.3B to refine decompiled code:

```bash
python3 cleanup.py
```

- Requires: `torch`, `transformers`
- Automatically detects device: MPS (Apple Silicon) > CUDA > CPU
- Processes files from `decompiled/src/` to `decompiled/cleaned/`
- Skips already-processed files
- Model: `deepseek-ai/deepseek-coder-1.3b-instruct`

### Python Virtual Environment

```bash
cd decompiled/venv
# Activate (platform-specific)
source bin/activate  # Linux/Mac
# or
Scripts\activate    # Windows
```

## Code Organization

### File Naming Convention

Decompiled files follow this pattern:
```
{segment}:{offset}_{function_name}.c
```

Examples:
- `1000:0000_entry.c` - Entry point
- `1000:011e_FUN_1000_011e.c` - Function at offset 0x011e
- `1000:120a_FUN_1000_120a.c` - Function at offset 0x120a

**Pattern:** `{address_segment}:{address_offset}_{FUN_{segment}_{offset}}.c`

### Function Naming

Ghidra automatically generates function names:
- `FUN_{segment}_{offset}` for unnamed functions
- Original names preserved when available in symbols
- `entry` for the program entry point

### Address Format

- Segments use 4-digit hex: `1000`, `1110`, `1138`, `1150`, etc.
- Offsets use 4-digit hex: `0000`, `011e`, `120a`, etc.
- Full format: `{segment}:{offset}` (e.g., `1000:011e`)

## Code Patterns and Conventions

### Calling Conventions

**16-bit Windows specific:**
- `__cdecl16near` - Near call, CDECL convention
- `__cdecl16far` - Far call, CDECL convention
- Functions use segment:offset addressing

### Type Usage

**Common Ghidra-generated types:**
- `undefined1`, `undefined2`, `undefined4` - Unknown/untyped data
- `uint`, `ulong` - Unsigned integers
- `code *` - Function pointers
- `char *` - String/byte pointers
- `bool` - Boolean values

### Variable Naming

**Ghidra-generated patterns:**
- `param_1`, `param_2`, ... - Function parameters
- `uVar1`, `uVar2`, ... - Unsigned integer variables
- `iVar1`, `iVar2`, ... - Signed integer variables
- `puVar1`, `puVar2`, ... - Pointer to unsigned
- `pcVar1`, `pcVar2`, ... - Pointer to character/byte
- `in_BX`, `in_AX`, ... - Input registers
- `unaff_SI`, `unaff_DI`, ... - Unaffected registers

### Data References

**Global data format:** `DAT_{segment}_{offset}`
Examples:
- `DAT_1150_0038` - Data at segment 1150, offset 0038
- `DAT_1150_4eb6` - Data at segment 1150, offset 4eb6

**String references:** `s_{name}_{segment}_{offset}`
Examples:
- `s_AppEventMessage_1150_11da`
- `s_KERNEL_1150_412c`
- `s_GlobalAlloc_1150_4133`

### External API Calls

**Windows API calls (uppercase):**
- `INITTASK()`, `INITAPP()`
- `GETMODULEHANDLE()`, `GETPROCADDRESS()`
- `GETWINFLAGS()`
- `MESSAGEBOX()`
- `WAITEVENT()`

**System calls:**
- `swi(0x21)` - Software interrupt for DOS calls

### Code Structure

**Typical decompiled function:**
```c
/* Function: FUN_1000_011e at 1000:011e */

void __cdecl16near FUN_1000_011e(void)

{
  char *pcVar1;
  uint uVar2;
  // ... variable declarations

  // function body
  while( true ) {
    // ...
  }
  return;
}
```

**Entry point format:**
- Contains program metadata in comments
- Includes PE header information:
  - CS:IP (Code Segment:Instruction Pointer)
  - SS:SP (Stack Segment:Stack Pointer)
  - Linker version, Windows version
  - Program and application flags

## Memory and Segmentation

### Segment Addresses

Common segments observed:
- `1000` - Main code segment
- `1110` - Additional code
- `1138` - Runtime functions
- `1150` - Data segment

### Memory Layout

- **16-bit addressing** with segment:offset
- Near calls within same segment
- Far calls across segments
- Global addresses include both components

### Common Patterns

**Segment manipulation:**
```c
DAT_1150_0040 = (int)((ulong)uVar8 >> 0x10);  // Extract segment
DAT_1150_003e = in_BX;                         // Offset from BX register
```

**Pointer casting:**
```c
pcVar2 = (code *)swi(0x21);
DAT_1150_0042 = (*pcVar2)();  // Call through function pointer
```

## Gotchas and Important Notes

### 1. Ghidra Decompilation Limitations

- Variable names are auto-generated (not meaningful)
- Some types marked as `undefined` when Ghidra couldn't infer
- Register usage (`unaff_*`) indicates Ghidra uncertainty
- Code may not compile without modifications
- Some control flow patterns may be inaccurate

### 2. 16-bit Windows Specifics

- Far/near pointer distinctions matter
- Segment:offset arithmetic appears throughout
- Windows 3.10 API usage (not Win32)
- New Executable (NE) format, not PE

### 3. Code Quality Issues

- Duplicate code between similar functions
- Some stub functions are empty (e.g., `FUN_1000_0427`)
- Complex bit manipulation for memory management
- String concatenation with offset arithmetic

### 4. File Dependencies

- `cleanup.py` requires specific path: `/Users/mitch/.openclaw/workspace/hwh/decompiled/src`
- Absolute paths are hardcoded in scripts
- Scripts may need path updates for different environments

### 5. Data Files

- `.hhi` files contain game data (binary with embedded text/dialog)
- Not plain text - contain story/dialog content with character info
- `bioclass.hhi` contains biology class scenario script

## Working with This Codebase

### Searching for Functions

**By address:**
```bash
ls decompiled/src/ | grep "1000:120a"
```

**By name pattern:**
```bash
ls decompiled/src/ | grep "FUN_1000_11"
```

### Understanding Cross-References

When analyzing a function:
1. Look at called functions (e.g., `FUN_1110_05be`)
2. Check global data references (`DAT_1150_*`)
3. Note string references (`s_*_1150_*`)
4. Follow function pointers

### Renaming Functions

To improve readability, consider:
- Rename based on Windows API calls used
- Group related functionality
- Document purpose in comments
- Be cautious - renaming may break scripts

## Testing

**Model Testing:**
```bash
# Test model loading and basic functionality
/tmp/llm4decompile_venv/bin/python test_model.py
```

No automated test suite exists. Manual verification approach:
1. Compare decompiled output with disassembly
2. Cross-reference with Windows API documentation
3. Verify memory access patterns make sense
4. Check for obvious decompiler errors

## Code Quality and Annotations

### What Has Been Done

**Fast Annotation (COMPLETE):**
- All 1,253 non-stub functions annotated
- Windows 3.1 API documentation added
- Calling conventions annotated (`__cdecl16near/far`)
- Data references explained (`DAT_<seg>_<off>`, `s_<name>_<seg>_<off>`)
- Register variables documented (`in_BX`, `unaff_SI`, etc.)
- Function descriptions based on address patterns
- Segment information included

**Function Categories Identified:**
- Entry/initialization functions
- Event/message dispatchers
- Window procedures
- Memory management
- Game state updates
- Dialogue system
- Character animation
- Audio playback
- File I/O
- Data structures (lists, trees, queues)

**Key Windows APIs Documented:**
- INITTASK(), INITAPP() - Application initialization
- GETMODULEHANDLE(), GETPROCADDRESS() - Dynamic loading
- MESSAGEBOX() - Dialog display
- WAITEVENT() - Message handling
- GlobalAlloc/Free/Lock/Unlock - Memory management
- Plus ~200+ other Windows 3.1 APIs

### Output Directories

```
decompiled/
├── src/              # Original Ghidra output (1,271 files)
├── cpp_annotated/    # Annotated C++ (1,253 files) ✅ RECOMMENDED
└── cpp/              # LLM-refined C++ (in progress)
```

## Related Tools

- **Ghidra** - Primary decompiler
- **DeepSeek Coder** - Code refinement/cleanup
- **Python 3** - Scripting for cleanup
- **Jython** - Ghidra scripting

## Project Statistics

- ~90 decompiled functions
- ~39,000 lines of decompiled C code
- 16-bit NE Windows executable
- Target: Windows 3.10

## References

- Original target: Hollywood High (1996) by Theatrix Interactive, Inc.
- File format: New Executable (NE)
- Linker: Version 7.1
- API: Windows 3.10 Protected Mode
