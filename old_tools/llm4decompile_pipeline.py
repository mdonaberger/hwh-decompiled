#!/usr/bin/env python3
"""
LLM4Decompile Pipeline for 16-bit Windows Ghidra Output
Processes decompiled C code from Ghidra and refines it using LLM4Decompile-Ref
"""

import os
import sys
import re
import torch
from transformers import AutoTokenizer, AutoModelForCausalLM
from pathlib import Path
from typing import List, Dict, Optional

# Configuration
MODEL_PATH = 'LLM4Binary/llm4decompile-6.7b-v2'  # V2 Model for refining Ghidra pseudo-code
SRC_DIR = '/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decompiled/src'
OUTPUT_DIR = '/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decompiled/cpp'

# Windows 95-era 16-bit executable knowledge
WINDOWS_16BIT_CONTEXT = """
This code is from a 16-bit Windows 3.10 application (Hollywood High, 1996).
Key characteristics:
- Uses segment:offset addressing (16-bit protected mode)
- Windows 3.1 API calls (WINPROCS near/far)
- New Executable (NE) format
- Calling conventions: __cdecl16near, __cdecl16far
- Memory management: GlobalAlloc, GlobalFree, GlobalLock, GlobalUnlock
- Application entry point: WinMain/WinProc pattern
- Common segments: 1000 (code), 1110 (code), 1138 (runtime), 1150 (data)

Typical patterns:
- DAT_<segment>_<offset> = global data variables
- s_<name>_<segment>_<offset> = string constants
- FUN_<segment>_<offset> = function names
- Windows API calls are uppercase (INITAPP, GETMODULEHANDLE, etc.)
- Near calls within segment, far calls across segments
"""

# System prompt with Windows context
SYSTEM_PROMPT = """# Refine the following Ghidra-decompiled pseudo-code into clean, well-documented C++ code.

The code is from a 16-bit Windows 3.10 application. Keep the original logic but:
1. Add meaningful comments explaining what the code does
2. Improve variable names where the purpose is clear
3. Add function documentation comments
4. Preserve all segment/offset references and Windows API calls
5. Keep the original data structure and memory layout
6. Add context about typical Windows 3.1 application patterns
7. Maintain the original calling conventions (__cdecl16near/far)
8. Preserve all DAT_ and s_ references exactly as-is

# Output should be compilable C++ with detailed comments.
"""

# Function knowledge base - inferred from common Windows patterns
FUNCTION_KNOWLEDGE = {
    "entry": "Application entry point - initializes Windows app, sets up message pump",
    "INITTASK": "Initialize task - Windows 3.1 task initialization",
    "INITAPP": "Initialize application - register window class, create main window",
    "GETMODULEHANDLE": "Get module handle - retrieve handle to module/library",
    "GETPROCADDRESS": "Get procedure address - resolve function pointer from DLL",
    "GETWINFLAGS": "Get Windows flags - retrieve system configuration flags",
    "WAITEVENT": "Wait for event - block until Windows message arrives",
    "MESSAGEBOX": "Display message box - show modal dialog to user",
    "swi(0x21)": "DOS interrupt 0x21 - DOS API call",
}

# Windows API parameter descriptions
API_KNOWLEDGE = {
    "INITAPP": "(className) - Register window class and create application window",
    "GETMODULEHANDLE": "(moduleName) - Get handle to module",
    "GETPROCADDRESS": "(hModule, functionName) - Get function pointer from DLL",
    "MESSAGEBOX": "(text, title, style, ...) - Display message box dialog",
}

def detect_device() -> str:
    """Detect the best available device for model inference."""
    if torch.backends.mps.is_available():
        return "mps"
    elif torch.cuda.is_available():
        return "cuda"
    else:
        return "cpu"

def load_model(model_path: str):
    """Load the LLM4Decompile-Ref model and tokenizer."""
    device = detect_device()
    print(f"Using device: {device}")

    print(f"Loading model: {model_path}")
    tokenizer = AutoTokenizer.from_pretrained(model_path, trust_remote_code=True)

    # Choose dtype based on device
    dtype = torch.float16
    if device == "cuda":
        dtype = torch.bfloat16

    model = AutoModelForCausalLM.from_pretrained(
        model_path,
        torch_dtype=dtype,
        trust_remote_code=True
    ).to(device)

    return tokenizer, model, device

def parse_function_header(content: str) -> Dict[str, str]:
    """Extract function metadata from Ghidra output."""
    result = {}

    # Extract function comment line
    match = re.search(r'/\*\s*Function:\s*(\S+)\s+at\s+(\S+)\s*\*/', content)
    if match:
        result['name'] = match.group(1)
        result['address'] = match.group(2)

    # Extract function signature
    match = re.search(r'(\w+\s+(?:__cdecl16(?:near|far)\s+)?)\s*(\w+)\s*\(([^)]*)\)', content)
    if match:
        result['calling_convention'] = match.group(1).strip()
        result['return_type'] = 'void'
        result['signature'] = match.group(0)

    return result

def add_windows_context(code: str, func_info: Dict[str, str]) -> str:
    """Add Windows 95-era context comments to the code."""
    lines = code.split('\n')
    enhanced_lines = []

    for line in lines:
        # Add comments for Windows API calls
        for api_name in API_KNOWLEDGE:
            if api_name in line and api_name + '(' in line:
                if not line.strip().startswith('//'):
                    enhanced_lines.append(f"    // {api_name}: {API_KNOWLEDGE[api_name]}")

        enhanced_lines.append(line)

    return '\n'.join(enhanced_lines)

def format_prompt(content: str) -> str:
    """Format the decompiled code for LLM4Decompile-Ref."""
    return f"# This is the assembly code:\n{content.strip()}\n# What is the source code?\n"

def refine_with_llm(tokenizer, model, device: str, prompt: str, max_new_tokens: int = 2048) -> str:
    """Use LLM to refine the decompiled code."""
    inputs = tokenizer(prompt, return_tensors="pt").to(model.device)

    with torch.no_grad():
        outputs = model.generate(
            **inputs,
            max_new_tokens=max_new_tokens,
            do_sample=False,
            temperature=0.0,
            pad_token_id=tokenizer.eos_token_id
        )

    refined_code = tokenizer.decode(outputs[0][len(inputs[0]:-1)])
    return refined_code

def convert_to_cpp(c_code: str, func_name: str, address: str) -> str:
    """Convert refined C code to C++ with additional documentation."""
    lines = c_code.split('\n')
    cpp_lines = [
        "//",
        f"// Function: {func_name} at {address}",
        "// Decompiled and refined from Hollywood High (1996) 16-bit Windows application",
        "//",
        ""
    ]

    # Add function description based on name/address
    if func_name == "entry":
        cpp_lines.append("// Entry point - Windows application initialization")
        cpp_lines.append("// Initializes task, sets up message pump, processes Windows events")
        cpp_lines.append("")
    elif "FUN_" in func_name:
        # Extract address
        addr_match = re.search(r'(\w+)$', func_name)
        if addr_match:
            addr = addr_match.group(1)
            cpp_lines.append(f"// Function at address {addr}")
            cpp_lines.append("")

    for line in lines:
        # Convert C-style comments to C++ style (though both work in C++)
        line = line.replace('/* ', '// ').replace(' */', '')

        # Add type annotations where helpful
        if '__cdecl16near' in line:
            line = line.replace('__cdecl16near', '__cdecl16near // Near call (same segment)')
        elif '__cdecl16far' in line:
            line = line.replace('__cdecl16far', '__cdecl16far // Far call (cross-segment)')

        cpp_lines.append(line)

    return '\n'.join(cpp_lines)

def process_file(filepath: Path, tokenizer, model, device: str, output_dir: Path) -> bool:
    """Process a single decompiled C file."""
    print(f"Processing: {filepath.name}")

    try:
        # Read decompiled code
        with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()

        # Skip empty or stub files
        if 'return;' in content and len(content) < 100:
            print(f"  Skipping stub function")
            return False

        # Parse function info
        func_info = parse_function_header(content)
        func_name = func_info.get('name', 'unknown')
        address = func_info.get('address', 'unknown')

        # Format prompt for LLM
        prompt = format_prompt(content)

        # Refine with LLM
        print(f"  Refining with LLM...")
        refined_c = refine_with_llm(tokenizer, model, device, prompt)

        # Convert to C++ with documentation
        cpp_code = convert_to_cpp(refined_c, func_name, address)

        # Add Windows context
        cpp_code = add_windows_context(cpp_code, func_info)

        # Write output
        output_filename = filepath.stem + '.cpp'
        output_path = output_dir / output_filename

        with open(output_path, 'w', encoding='utf-8') as f:
            f.write(cpp_code)

        print(f"  Saved to: {output_filename}")
        return True

    except Exception as e:
        print(f"  Error: {e}")
        return False

def main():
    """Main processing pipeline."""
    print("=" * 60)
    print("LLM4Decompile Pipeline for 16-bit Windows Code")
    print("=" * 60)
    print()

    # Create output directory
    output_path = Path(OUTPUT_DIR)
    output_path.mkdir(parents=True, exist_ok=True)

    # Load model
    try:
        tokenizer, model, device = load_model(MODEL_PATH)
    except Exception as e:
        print(f"Error loading model: {e}")
        print("\nNote: The model may need to be downloaded from Hugging Face.")
        print(f"Model path: {MODEL_PATH}")
        print("Run: huggingface-cli download LLM4Binary/llm4decompile-6.7b-v2")
        sys.exit(1)

    # Get list of C files
    src_path = Path(SRC_DIR)
    if not src_path.exists():
        print(f"Source directory not found: {SRC_DIR}")
        sys.exit(1)

    c_files = sorted(list(src_path.glob('*.c')))
    print(f"Found {len(c_files)} decompiled C files")
    print()

    # Process files
    successful = 0
    skipped = 0
    failed = 0

    for c_file in c_files:
        if process_file(c_file, tokenizer, model, device, output_path):
            successful += 1
        else:
            failed += 1

        # Skip stub files
        if 'return;' in c_file.read_text() and len(c_file.read_text()) < 100:
            skipped += 1

    print()
    print("=" * 60)
    print("Processing complete!")
    print(f"Successful: {successful}")
    print(f"Failed: {failed}")
    print(f"Skipped (stubs): {skipped}")
    print(f"Output directory: {OUTPUT_DIR}")
    print("=" * 60)

if __name__ == "__main__":
    main()
