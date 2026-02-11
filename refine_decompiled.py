#!/usr/bin/env python3
"""
Enhanced code refinement for Hollywood High decompiled code.
Uses DeepSeek Coder with Windows 95-era knowledge.
"""

import os
import re
import torch
from pathlib import Path
from transformers import AutoTokenizer, AutoModelForCausalLM
import time
from tqdm import tqdm

# Configuration
MODEL_ID = "deepseek-ai/deepseek-coder-1.3b-instruct"
SRC_DIR = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decompiled/src"
OUTPUT_DIR = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decompiled/cpp"
MAX_FILES_TO_PROCESS = 20  # Process first 20 files for demonstration

# Windows 95-era knowledge
WINDOWS_CONTEXT = """
This is decompiled C code from Hollywood High (1996), a 16-bit Windows 3.10 educational application.

KEY ARCHITECTURE DETAILS:
- 16-bit protected mode with segment:offset addressing
- New Executable (NE) format (not PE - Windows 95+ format)
- Windows 3.1 API with near/far calling conventions
- __cdecl16near = call within same segment
- __cdecl16far = call across segments

MEMORY SEGMENTS:
- 1000: Main code segment
- 1110: Additional code
- 1138: Runtime functions
- 1150: Data segment

DATA REFERENCES:
- DAT_<segment>_<offset> = global data variables
- s_<name>_<segment>_<offset> = string constants

COMMON WINDOWS 3.1 APIS:
- INITTASK() - Initialize Windows task environment
- INITAPP(className) - Initialize app (register window class, create window)
- GETMODULEHANDLE(moduleName) - Get module handle
- GETPROCADDRESS(hModule, funcName) - Get function pointer from DLL
- GETWINFLAGS() - Get system configuration flags
- WAITEVENT() - Wait for Windows message event
- MESSAGEBOX(text, title, ...) - Display dialog box
- GlobalAlloc/Free/Lock/Unlock - Memory management

TYPICAL APPLICATION PATTERN:
1. Entry point calls INITTASK() to initialize Windows task
2. Call INITAPP() to set up window class and create main window
3. Use GETWINFLAGS() to detect system capabilities
4. Enter message loop (WAITEVENT)
5. Process messages through window procedures

"""

# Function descriptions based on common Windows patterns
FUNCTION_DESCRIPTIONS = {
    "entry": "Application entry point - Initializes Windows task, sets up message loop, and handles application lifecycle",
    "FUN_1000_000c": "Alternative entry point - Similar to main entry point function",
    "FUN_1000_011e": "Message dispatcher - Processes Windows message queue, dispatches to handlers",
    "FUN_1000_0162": "Window procedure or message handler - Processes individual messages",
    "FUN_1000_120a": "Memory copy function - Copies data between buffers (like memcpy)",
    "FUN_1000_16a2": "Initialize Windows API function pointers - Loads GlobalAlloc, GlobalFree, etc. from KERNEL.DLL",
    "FUN_1000_1f04": "Flag manipulation function - Sets or clears bit flags, possibly for window state",
    "FUN_1000_1e9a": "Timer or event handler - Related to time-based operations",
    "FUN_1000_2db4": "Data structure manipulation - Handles linked list or tree structures",
    "FUN_1000_2dd8": "Recursive function - Possibly tree traversal or search",
}

def detect_device() -> str:
    if torch.backends.mps.is_available():
        return "mps"
    elif torch.cuda.is_available():
        return "cuda"
    return "cpu"

def load_model():
    device = detect_device()
    print(f"Using device: {device}")
    print(f"Loading model: {MODEL_ID}")
    print("This may take a minute...", flush=True)

    tokenizer = AutoTokenizer.from_pretrained(MODEL_ID, trust_remote_code=True)
    model = AutoModelForCausalLM.from_pretrained(
        MODEL_ID,
        trust_remote_code=True,
        torch_dtype=torch.float16
    ).to(device)

    print("Model loaded!", flush=True)
    return tokenizer, model, device

def get_function_description(func_name: str) -> str:
    """Get description for a function based on its name."""
    for pattern, desc in FUNCTION_DESCRIPTIONS.items():
        if pattern in func_name:
            return desc
    return "Windows application function - Part of Hollywood High game logic"

def is_stub_function(content: str) -> bool:
    """Check if this is a stub (empty/minimal) function."""
    lines = [l for l in content.split('\n') if l.strip() and not l.strip().startswith('//')]
    if len(lines) <= 5 and 'return;' in content:
        return True
    if len(content.strip()) < 150:
        return True
    return False

def refine_function(tokenizer, model, device, content: str, func_name: str, address: str) -> str:
    """Refine a single function using DeepSeek Coder."""

    description = get_function_description(func_name)

    prompt = f"""### Instruction:
You are refactoring decompiled C code from a 16-bit Windows 3.10 application (Hollywood High, 1996).

{WINDOWS_CONTEXT}

FUNCTION DETAILS:
- Name: {func_name}
- Address: {address}
- Description: {description}

YOUR TASK:
1. Convert to clean, modern C++ code
2. Add detailed comments explaining Windows 3.1 patterns
3. Improve readability while preserving exact logic
4. Add function header documentation
5. Keep all DAT_ and s_ references unchanged
6. Preserve __cdecl16near/far calling conventions
7. Document Windows API calls with inline comments
8. Output must be complete C++ code

```c
{content}
```

### Response:
"""

    inputs = tokenizer(prompt, return_tensors="pt").to(device)
    print(f"  Input tokens: {len(inputs[0])}", flush=True)

    with torch.no_grad():
        outputs = model.generate(
            **inputs,
            max_new_tokens=2048,
            do_sample=False,
            pad_token_id=tokenizer.eos_token_id
        )

    full_output = tokenizer.decode(outputs[0], skip_special_tokens=True)

    if "### Response:" in full_output:
        refined = full_output.split("### Response:")[1].strip()
    else:
        refined = full_output

    return refined

def add_file_header(code: str, func_name: str, address: str, description: str) -> str:
    """Add file header with documentation."""
    header = f"""//
// ================================================================
// Hollywood High (1996) - Decompiled and Refined C++ Code
// ================================================================
//
// Function: {func_name}
// Address: {address}
// Description: {description}
//
// Original: 16-bit Windows 3.10 NE executable
// Refined: Enhanced with Windows API documentation and comments
//
// ================================================================
//

"""
    return header + code

def process_file(filepath: Path, tokenizer, model, device, output_dir: Path) -> bool:
    """Process a single decompiled file."""

    print(f"\nProcessing: {filepath.name}", flush=True)

    try:
        with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()

        if is_stub_function(content):
            print("  Skipping stub function", flush=True)
            return False

        # Extract function info
        func_name = filepath.stem.split('_')[-1] if '_' in filepath.stem else filepath.stem
        address = filepath.stem.split('_')[0] if ':' in filepath.stem else 'unknown'

        # Get description
        description = get_function_description(func_name)

        print(f"  Function: {func_name}", flush=True)
        print(f"  Description: {description}", flush=True)

        # Refine the code
        print("  Refining...", flush=True)
        refined = refine_function(tokenizer, model, device, content, func_name, address)

        # Add header
        final_code = add_file_header(refined, func_name, address, description)

        # Write output
        output_path = output_dir / f"{filepath.stem}.cpp"
        with open(output_path, 'w', encoding='utf-8') as f:
            f.write(final_code)

        print(f"  Saved: {output_path.name}", flush=True)
        return True

    except Exception as e:
        print(f"  Error: {e}", flush=True)
        import traceback
        traceback.print_exc()
        return False

def main():
    """Main processing loop."""

    print("=" * 70)
    print("Hollywood High Code Refinement Pipeline")
    print("Using DeepSeek Coder with Windows 95-era Knowledge")
    print("=" * 70)
    print()

    # Create output directory
    output_path = Path(OUTPUT_DIR)
    output_path.mkdir(parents=True, exist_ok=True)

    # Load model
    tokenizer, model, device = load_model()

    # Get list of C files
    src_path = Path(SRC_DIR)
    c_files = sorted(list(src_path.glob('*.c')))

    print(f"\nFound {len(c_files)} decompiled C files")
    print(f"Processing first {min(MAX_FILES_TO_PROCESS, len(c_files))} files...")
    print()

    # Process files with progress bar
    successful = 0
    failed = 0
    skipped = 0

    files_to_process = c_files[:MAX_FILES_TO_PROCESS]

    for c_file in tqdm(files_to_process, desc="Processing files"):
        try:
            with open(c_file, 'r') as f:
                content = f.read()

            if is_stub_function(content):
                skipped += 1
                continue

            if process_file(c_file, tokenizer, model, device, output_path):
                successful += 1
            else:
                failed += 1

        except Exception as e:
            print(f"  Error: {e}")
            failed += 1

    # Summary
    print()
    print("=" * 70)
    print("Processing Complete!")
    print(f"  Successfully refined: {successful}")
    print(f"  Failed: {failed}")
    print(f"  Skipped (stubs): {skipped}")
    print(f"  Output directory: {OUTPUT_DIR}")
    print("=" * 70)
    print(f"\nSample refined files:")
    for f in sorted(output_path.glob('*.cpp'))[:3]:
        print(f"  - {f.name} ({f.stat().st_size} bytes)")

if __name__ == "__main__":
    main()
