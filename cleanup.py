# cleanup.py
import os
import torch
from transformers import AutoTokenizer, AutoModelForCausalLM

# Using a small, efficient code model for cleanup
model_id = "deepseek-ai/deepseek-coder-1.3b-instruct"

# Check device
if torch.backends.mps.is_available():
    device = "mps"
    print("Using MPS (Apple Silicon)")
elif torch.cuda.is_available():
    device = "cuda"
    print("Using CUDA")
else:
    device = "cpu"
    print("Using CPU")

print(f"Loading model {model_id}...")
try:
    tokenizer = AutoTokenizer.from_pretrained(model_id, trust_remote_code=True)
    model = AutoModelForCausalLM.from_pretrained(model_id, trust_remote_code=True, torch_dtype=torch.float16).to(device)
except Exception as e:
    print(f"Failed to load model: {e}")
    exit(1)

src_dir = "/Users/mitch/.openclaw/workspace/hwh/decompiled/src"
out_dir = "/Users/mitch/.openclaw/workspace/hwh/decompiled/cleaned"

if not os.path.exists(src_dir):
    print(f"Source dir {src_dir} not found. Ghidra export failed?")
    exit(1)

if not os.path.exists(out_dir):
    os.makedirs(out_dir)

files = sorted([f for f in os.listdir(src_dir) if f.endswith(".c")])
print(f"Found {len(files)} files to process.")

for fname in files:
    fpath = os.path.join(src_dir, fname)
    out_path = os.path.join(out_dir, fname)

    # Skip if already processed
    if os.path.exists(out_path):
        print(f"Skipping {fname} (already exists)")
        continue
        
    print(f"Refining {fname}...")
    with open(fpath, "r") as f:
        code = f.read()
        
    if len(code.strip()) == 0:
        continue
        
    # Prompt for DeepSeek Coder
    prompt = f"### Instruction:\nThe following is decompiled C code from a 16-bit Windows application. It may have messy variable names and structure. Refine it to be cleaner and more readable C code, adding comments where possible.\n\nCode:\n{code}\n\n### Response:\n"
    
    inputs = tokenizer(prompt, return_tensors="pt").to(device)
    
    try:
        with torch.no_grad():
            outputs = model.generate(**inputs, max_new_tokens=1024, do_sample=False)
            
        # Extract response
        full_output = tokenizer.decode(outputs[0], skip_special_tokens=True)
        # Simple parsing to get the response part
        if "### Response:" in full_output:
            refined = full_output.split("### Response:")[1].strip()
        else:
            refined = full_output
            
        with open(os.path.join(out_dir, fname), "w") as f:
            f.write(refined)
            
        print(f"Saved cleaned version to {os.path.join(out_dir, fname)}")
        count += 1
        
    except Exception as e:
        print(f"Error processing {fname}: {e}")

print("Cleanup demonstration complete.")
