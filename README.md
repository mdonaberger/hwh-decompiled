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

# To-Do

 1. Translate spaghetti code back to pseudo-C.
 2. Attempt to see what new automated tools like LLM4Decompile can do to old software like this with the right prompt.
 3. Attempt to see if OpenClaw armed with a number of documentation methods can reverse engineer the binary some more.
 4. Dump all art assets in the binary to a workable format -> develop a tool to reinsert or replace assets. 
 5. Explore the notion of reimplementing the engine in a modern tool like PyGame and utilizing modern AI-powered TTS solutions.
 6. Stop acting like an engineer and get abck to doing real work.

best,

mitch
