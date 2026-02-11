#!/usr/bin/env python3
"""
Enhanced code refinement pipeline for Hollywood High decompiled code.
Uses DeepSeek Coder with Windows 95-era knowledge to refine decompiled C into well-documented C++.
"""

import os
import re
import torch
from pathlib import Path
from typing import Dict, List, Optional
import json

try:
    from transformers import AutoTokenizer, AutoModelForCausalLM
except ImportError:
    print("Error: transformers not installed. Run: pip install transformers torch")
    exit(1)

# Configuration
MODEL_ID = "deepseek-ai/deepseek-coder-1.3b-instruct"
SRC_DIR = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decompiled/src"
OUTPUT_DIR = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decompiled/cpp"

# Windows 95-era 16-bit executable context
WINDOWS_16BIT_KNOWLEDGE = """
Context: This code is from Hollywood High (1996), a 16-bit Windows 3.10 educational application.

Architecture Details:
- 16-bit protected mode with segment:offset addressing
- New Executable (NE) format, not PE
- Windows 3.1 API (WINPROCS near/far calls)
- Calling conventions: __cdecl16near (same segment), __cdecl16far (cross-segment)

Memory Model:
- Segments: 1000 (main code), 1110 (code), 1138 (runtime), 1150 (data)
- DAT_<segment>_<offset> = global data variables
- s_<name>_<segment>_<offset> = string constants
- Near calls = within segment, Far calls = across segments

Common Windows 3.1 APIs:
- INITTASK() - Initialize Windows task
- INITAPP(className) - Initialize application (register window class, create window)
- GETMODULEHANDLE(moduleName) - Get module handle
- GETPROCADDRESS(hModule, funcName) - Get function pointer from DLL
- GETWINFLAGS() - Get system configuration flags
- WAITEVENT() - Wait for Windows message
- MESSAGEBOX(text, title, style, ...) - Display dialog
- GlobalAlloc/Free/Lock/Unlock - Memory management

Application Pattern:
1. Entry point calls INITTASK()
2. Initialize application with INITAPP()
3. Get system info with GETWINFLAGS()
4. Set up message handling loop
5. Call window procedures for events
"""

# Function knowledge based on common Windows patterns
FUNCTION_PATTERNS = {
    # Entry/initialization
    "entry": "Application entry point - Initializes Windows task, sets up message pump",
    r"FUN_1000_000c": "Entry point variant - Similar to entry() function",

    # Windows API wrappers and initialization
    r"FUN_1000_011e": "Event/message dispatcher - Processes Windows message queue",
    r"FUN_1000_0162": "Window procedure or message handler",
    r"FUN_1000_4a0c": "Error handler or cleanup function",
    r"FUN_1000_4a21": "Application cleanup on exit",

    # Memory management (segment 16a2 pattern)
    r"FUN_1000_16a2": "Initialize Windows API function pointers (GlobalAlloc, GlobalFree, etc.)",
    r"FUN_1000_1767": "Related to memory management or API setup",

    # Data manipulation
    r"FUN_1000_120a": "Memory copy function (like memcpy)",

    # Unknown/analyzed functions
    r"FUN_1000_1f04": "Bit manipulation or flag setting function",
    r"FUN_1000_1e9a": "Called by 1f04, possibly related to timer or event handling",
}

# Variable name improvements
VAR_REPLACEMENTS = {
    "param_1": "param1",
    "param_2": "param2",
    "param_3": "param3",
    "uVar1": "tempUInt1",
    "uVar2": "tempUInt2",
    "iVar1": "tempInt1",
    "iVar2": "tempInt2",
    "puVar1": "tempPtr1",
    "puVar2": "tempPtr2",
    "pcVar1": "tempCharPtr1",
    "pcVar2": "tempCharPtr2",
    "cVar1": "tempChar1",
}

def detect_device() -> str:
    """Detect the best available device."""
    if torch.backends.mps.is_available():
        return "mps"
    elif torch.cuda.is_available():
        return "cuda"
    return "cpu"

def load_model(model_id: str):
    """Load DeepSeek Coder model."""
    device = detect_device()
    print(f"Using device: {device}")

    print(f"Loading model: {model_id}")
    tokenizer = AutoTokenizer.from_pretrained(model_id, trust_remote_code=True)
    model = AutoModelForCausalLM.from_pretrained(
        model_id,
        trust_remote_code=True,
        torch_dtype=torch.float16
    ).to(device)

    return tokenizer, model, device

def parse_function_info(content: str, filename: str) -> Dict[str, str]:
    """Extract function metadata from Ghidra decompiled code."""
    info = {
        'name': 'unknown',
        'address': 'unknown',
        'calling_convention': '',
        'signature': '',
        'description': '',
    }

    # Extract function name from comment
    match = re.search(r'/\*\s*Function:\s*(\S+)\s+at\s+(\S+)\s*\*/', content)
    if match:
        info['name'] = match.group(1)
        info['address'] = match.group(2)

    # Extract calling convention and return type
    match = re.search(r'(void|undefined\d|undefined\*|char\s*\*|int|uint)\s+(__cdecl16(?:near|far)\s+)?(\w+|FUN_\w+)', content)
    if match:
        info['return_type'] = match.group(1)
        info['calling_convention'] = match.group(2) or ''
        info['function_name'] = match.group(3)

    # Try to match function pattern and add description
    for pattern, description in FUNCTION_PATTERNS.items():
        if re.search(pattern, info['name']) or re.search(pattern, filename):
            info['description'] = description
            break

    # If entry point, add specific description
    if info['name'] == 'entry' or info['address'] == '1000:0000':
        info['description'] = "Application entry point - Initializes Windows task, message loop, and event handling"

    return info

def create_refinement_prompt(content: str, func_info: Dict[str, str]) -> str:
    """Create a prompt for DeepSeek Coder to refine the decompiled code."""
    prompt = f"""### Instruction:
You are analyzing and refining decompiled C code from a 16-bit Windows 3.10 application (Hollywood High, 1996).

{WINDOWS_16BIT_KNOWLEDGE}

Function Information:
- Name: {func_info['name']}
- Address: {func_info['address']}
- Description: {func_info['description']}

Your task:
1. Refine the code to be clean, readable C++ (not C)
2. Add detailed comments explaining what each section does
3. Improve variable names where the purpose is clear (keep DAT_ and s_ references)
4. Add a function header comment documenting purpose and behavior
5. Preserve all original logic, DAT_ references, and Windows API calls
6. Keep __cdecl16near/far calling conventions
7. Add comments about Windows 3.1 patterns where applicable
8. Output should be well-documented C++ code

Original Decompiled Code:
```c
{content}
```

### Response:
"""
    return prompt

def refine_code(tokenizer, model, device: str, prompt: str, max_new_tokens: int = 2048) -> str:
    """Use DeepSeek Coder to refine the code."""
    inputs = tokenizer(prompt, return_tensors="pt").to(device)

    with torch.no_grad():
        outputs = model.generate(
            **inputs,
            max_new_tokens=max_new_tokens,
            do_sample=False,
            temperature=0.0,
            pad_token_id=tokenizer.eos_token_id
        )

    full_output = tokenizer.decode(outputs[0], skip_special_tokens=True)

    # Extract the response part after "### Response:"
    if "### Response:" in full_output:
        refined = full_output.split("### Response:")[1].strip()
    else:
        refined = full_output

    return refined

def enhance_cpp_code(code: str, func_info: Dict[str, str]) -> str:
    """Enhance the C++ code with additional documentation."""

    # Add file header
    header = f"""//
// Hollywood High (1996) - Decompiled and Refined
// Function: {func_info['name']} at {func_info['address']}
// Description: {func_info['description']}
//
// Original: 16-bit Windows 3.10 NE executable
// Refinement: Enhanced with Windows API documentation
//

"""
    lines = code.split('\n')
    enhanced_lines = [header]

    # Add explanatory comments for Windows API calls
    api_comments = {
        "INITTASK": "// Initialize Windows task - Sets up task environment",
        "INITAPP": "// Initialize application - Register window class and create main window",
        "GETMODULEHANDLE": "// Get module handle - Retrieves handle to DLL or EXE",
        "GETPROCADDRESS": "// Get procedure address - Resolve function pointer from DLL",
        "GETWINFLAGS": "// Get Windows flags - Retrieve system configuration",
        "WAITEVENT": "// Wait for event - Block until Windows message arrives",
        "MESSAGEBOX": "// Display message box - Show modal dialog to user",
        "swi(0x21)": "// DOS interrupt 0x21 - Call DOS API",
        "GlobalAlloc": "// Allocate global memory block (Windows 3.1)",
        "GlobalFree": "// Free global memory block",
        "GlobalLock": "// Lock global memory and get pointer",
        "GlobalUnlock": "// Unlock global memory",
    }

    for line in lines:
        # Add API comments
        for api, comment in api_comments.items():
            if api in line and api + '(' in line and not line.strip().startswith('//'):
                # Find indentation
                indent = len(line) - len(line.lstrip())
                enhanced_lines.append(' ' * indent + comment)

        # Enhance type comments
        if '__cdecl16near' in line:
            line = line.replace('__cdecl16near', '__cdecl16near  // Near call (same segment)')
        elif '__cdecl16far' in line:
            line = line.replace('__cdecl16far', '__cdecl16far  // Far call (cross-segment)')

        enhanced_lines.append(line)

    return '\n'.join(enhanced_lines)

def is_stub_function(content: str) -> bool:
    """Check if this is a stub function (empty or minimal)."""
    # Very short functions with just return
    if len(content.strip()) < 100 and 'return;' in content:
        return True
    # Just return statement with no logic
    lines = [l for l in content.split('\n') if l.strip() and not l.strip().startswith('//')]
    if len(lines) <= 3 and 'return;' in content:
        return True
    return False

def process_file(filepath: Path, tokenizer, model, device: str, output_dir: Path) -> bool:
    """Process a single decompiled C file."""
    print(f"Processing: {filepath.name}")

    try:
        # Read decompiled code
        with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()

        # Skip stub functions
        if is_stub_function(content):
            print(f"  Skipping stub function")
            return False

        # Parse function info
        func_info = parse_function_info(content, filepath.name)

        # Create refinement prompt
        prompt = create_refinement_prompt(content, func_info)

        # Refine with DeepSeek Coder
        print(f"  Refining with DeepSeek Coder...")
        refined_cpp = refine_code(tokenizer, model, device, prompt)

        # Enhance with additional documentation
        enhanced_cpp = enhance_cpp_code(refined_cpp, func_info)

        # Write output
        output_filename = filepath.stem + '.cpp'
        output_path = output_dir / output_filename

        with open(output_path, 'w', encoding='utf-8') as f:
            f.write(enhanced_cpp)

        print(f"  Saved to: {output_filename}")
        return True

    except Exception as e:
        print(f"  Error: {e}")
        import traceback
        traceback.print_exc()
        return False

def main():
    """Main processing pipeline."""
    print("=" * 70)
    print("Enhanced Code Refinement Pipeline for Hollywood High")
    print("Using DeepSeek Coder with Windows 95-era Knowledge")
    print("=" * 70)
    print()

    # Create output directory
    output_path = Path(OUTPUT_DIR)
    output_path.mkdir(parents=True, exist_ok=True)

    # Load model
    try:
        tokenizer, model, device = load_model(MODEL_ID)
    except Exception as e:
        print(f"Error loading model: {e}")
        exit(1)

    # Get list of C files
    src_path = Path(SRC_DIR)
    if not src_path.exists():
        print(f"Source directory not found: {SRC_DIR}")
        exit(1)

    c_files = sorted(list(src_path.glob('*.c')))
    print(f"Found {len(c_files)} decompiled C files")
    print()

    # Process files
    successful = 0
    failed = 0
    skipped = 0

    for c_file in c_files:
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
            print(f"Error processing {c_file.name}: {e}")
            failed += 1

    print()
    print("=" * 70)
    print("Processing Complete!")
    print(f"  Successfully refined: {successful}")
    print(f"  Failed: {failed}")
    print(f"  Skipped (stubs): {skipped}")
    print(f"  Output directory: {OUTPUT_DIR}")
    print("=" * 70)

if __name__ == "__main__":
    main()
