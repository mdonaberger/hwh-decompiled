#!/usr/bin/env python3
"""Test script - process one file to verify model works."""

import os
import sys

# Add the project directory to path
sys.path.insert(0, os.path.dirname(__file__))

from pathlib import Path
import torch
from transformers import AutoTokenizer, AutoModelForCausalLM

# Configuration
MODEL_ID = "deepseek-ai/deepseek-coder-1.3b-instruct"
SRC_DIR = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decompiled/src"
OUTPUT_DIR = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decompiled/cpp"

def detect_device() -> str:
    if torch.backends.mps.is_available():
        return "mps"
    elif torch.cuda.is_available():
        return "cuda"
    return "cpu"

def main():
    print("=" * 60)
    print("Test Script - Process One File")
    print("=" * 60)
    print(flush=True)

    device = detect_device()
    print(f"Device: {device}", flush=True)

    print(f"\nLoading model: {MODEL_ID}", flush=True)
    tokenizer = AutoTokenizer.from_pretrained(MODEL_ID, trust_remote_code=True)
    model = AutoModelForCausalLM.from_pretrained(
        MODEL_ID,
        trust_remote_code=True,
        torch_dtype=torch.float16
    ).to(device)
    print("Model loaded!", flush=True)

    # Read the entry point file
    entry_file = Path(SRC_DIR) / "1000:0000_entry.c"
    print(f"\nReading: {entry_file.name}", flush=True)

    with open(entry_file, 'r') as f:
        content = f.read()

    print(f"File size: {len(content)} bytes", flush=True)

    # Create a simple prompt
    prompt = f"""### Instruction:
Refine this decompiled C code into clean, well-documented C++.
Add comments explaining what the code does.

```c
{content[:2000]}  # First 2000 chars for testing
```

### Response:
"""

    print(f"\nTokenizing input...", flush=True)
    inputs = tokenizer(prompt, return_tensors="pt").to(device)
    print(f"Input tokens: {len(inputs[0])}", flush=True)

    print(f"\nGenerating...", flush=True)
    with torch.no_grad():
        outputs = model.generate(
            **inputs,
            max_new_tokens=512,
            do_sample=False,
            temperature=0.0,
            pad_token_id=tokenizer.eos_token_id
        )

    full_output = tokenizer.decode(outputs[0], skip_special_tokens=True)
    print(f"\nOutput tokens: {len(outputs[0])}", flush=True)

    if "### Response:" in full_output:
        refined = full_output.split("### Response:")[1].strip()
    else:
        refined = full_output

    # Save output
    output_path = Path(OUTPUT_DIR) / "test_output.cpp"
    output_path.parent.mkdir(parents=True, exist_ok=True)

    with open(output_path, 'w') as f:
        f.write(refined)

    print(f"\nSaved to: {output_path}", flush=True)
    print(f"Output length: {len(refined)} chars", flush=True)
    print("\nFirst 500 chars of output:")
    print(refined[:500])
    print("\n" + "=" * 60)
    print("Test complete!", flush=True)

if __name__ == "__main__":
    main()
