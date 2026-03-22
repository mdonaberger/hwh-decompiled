![Hollywood High Decompilation Experiment](https://m1s5.c20.e2-5.dev/files/images/hwhde.png)

# An Attempt at Decompiling and Rejiggering Hollywood High

Some old software by Theatrix, Inc, which has long since disappeared beneath a sea of acquisitions and patent library archives.

This is an experimental project meant to help serve in creating a modern reimplementation, or emulation inside of a WebASM VM.

I'd also like to be able to figure out a tool for injecting new characters and backgrounds, given the proliferation of image editing tools.

# Project Status

| Milestone | Description | Progress | Key Challenges | Tools & References |
|-----------|-------------|----------|----------------|-------------------|
| **1. Ghidra Analysis & Resource Mapping** | Complete disassembly using Ghidra, identify all resource locations (art, music, sprites), create comprehensive memory map and data structure documentation | 🟡 In Progress | Decoding proprietary resource formats, understanding Windows 3.1 memory management, identifying compressed assets | Ghidra, IDA Pro, Resource Hacker [github.com] |
| **2. Pseudo-C Generation** | Convert assembly to readable pseudo-code, document function signatures, identify core algorithms and data flow patterns | 🔴 Not Started | Handling 16-bit x86 quirks, translating segment:offset addressing, reconstructing lost type information | Ghidra decompiler, Hex-Rays, manual analysis [minexew.github.io] |
| **3. Re-assembleable Disassembly** | Create assembly that can be reassembled to bit-identical binaries, implement build system for original environment | 🔴 Not Started | Achieving byte-perfect matches, handling alignment/padding, recreating original build toolchain | MASM/TASM, custom build scripts [minexew.github.io] |
| **4. Windows 95 Recompilation** | Port code to compile in 32-bit environment while maintaining compatibility, implement compatibility layer for 16-bit APIs | 🔴 Not Started | API translation (Win16->Win32), thunking mechanisms, handling segment registers | Visual Studio 6.0, Wine, custom compatibility layer |
| **5. Mod Tools & SDK** | Develop tools for asset replacement, level editing, and code modification; create documentation for modders | 🔴 Not Started | Designing extensible architecture, preserving original asset formats, creating user-friendly tools | Custom toolchain, asset converters [slymods.info] |
| **6. Modern Compilation Targets** | Full native compilation for WebAssembly, x64, and ARM64 with platform abstraction layer | 🔴 Not Started | Complete API reimplementation, graphics/sound system rewrite, input handling modernization | Emscripten, LLVM, SDL2, OpenGL/WebGL [github.com] |

# Keygen Analysis Status

## Summary (2026-02-17)

After exhaustive binary analysis, I have successfully reverse-engineered the **unlock.exe algorithm structure**, but cannot determine the actual **base/adjustment values** through static analysis alone.

### What We Know (CONFIRMED ✓)

**Algorithm Structure:**
- Entry point: Function 31:1c11
- Validation: Function 21:03ab with magic constant 0x38306D49 ("Im08")
- Linked list lookup: Function 4:11f7 (head at 0x0864)
- Transformation: Function 4:1429 (lines 4:148c-4:1493)

**Transformation Algorithm:**
```asm
mov ax, si              ; Load client code
sub ax, [es:bx+10h]     ; Subtract base value
add ax, [es:bx+14h]     ; Add adjustment value
```

**Formula:** `response = (client_code - base) + adjustment`

**Linked List Node Structure:**
- +0x00: Next pointer (far pointer)
- +0x0C: Identifier (magic constant 0x38306D49)
- +0x10: Base value (16-bit) ← **UNKNOWN**
- +0x12: Upper bound (16-bit)
- +0x14: Adjustment value (16-bit) ← **UNKNOWN**

### What We Don't Know (CRITICAL ❌)

1. **Actual base value** stored at [es:bx+10h]
2. **Actual adjustment value** stored at [es:bx+14h]
3. **Where these values are initialized** (runtime vs static)

### Why Static Analysis Failed

The linked list at 0x0864 is **EMPTY at compile time**. Nodes are created at runtime from:
- Computed values based on some algorithm
- Loaded from encrypted/packed resources
- Generated from a seed/key derivation

### Known Working Pairs (PROBLEMATIC)

```
CVPP (600973) → FFSC2 (25930802)
MW   (824)    → FFSC2 (25930802)
```

Two different inputs produce the SAME output, which is mathematically impossible with the simple formula unless:
1. Multiple nodes exist with different base/adjustment for different input ranges
2. The lookup fails and returns a default value
3. The pairs are from different versions
4. The algorithm is more complex than discovered

### Files Created

1. **BINARY_ANALYSIS_COMPLETE.md** - Complete binary analysis documentation
2. **final_keygen_complete.py** - Keygen framework with correct algorithm structure
3. **search_nodes.py** - Python script to search for node structures in binary
4. **honest_keygen.py** - Honest assessment of limitations

### Next Steps (Dynamic Analysis Required)

1. **Debugger Setup**
   - DOSBox with debugger support
   - Set breakpoint at 4:148c
   - Enter known secret (CVPP)
   - Capture [es:bx+10h] and [es:bx+14h] values

2. **Memory Dumping**
   - Dump memory at 0x0864 after linked list initialization
   - Extract all node data

3. **Complete the Keygen**
   - Update VALIDATION_NODES with captured values
   - Test against known pairs
   - Generate new working keys

### Documentation

See **BINARY_ANALYSIS_COMPLETE.md** for full technical details including:
- Complete algorithm analysis
- Code locations and offsets
- Binary search results
- Static analysis limitations

---

# To-Do

 1. ✅ Translate spaghetti code back to pseudo-C.
 2. ✅ Attempt to see what new automated tools like LLM4Decompile can do to old software like this with the right prompt.
 3. ✅ Attempt to see if OpenClaw armed with a number of documentation methods can reverse engineer the binary some more.
 4. ❓ Dump all art assets in the binary to a workable format -> develop a tool to reinsert or replace assets.
 5. ❓ Explore the notion of reimplementing the engine in a modern tool like PyGame and utilizing modern AI-powered TTS solutions.
 6. 🔄 **DYNAMIC ANALYSIS** - Run unlock.exe under debugger to capture base/adjustment values for keygen
 7. ❓ Stop acting like an engineer and get back to doing real work.

best,

mitch
