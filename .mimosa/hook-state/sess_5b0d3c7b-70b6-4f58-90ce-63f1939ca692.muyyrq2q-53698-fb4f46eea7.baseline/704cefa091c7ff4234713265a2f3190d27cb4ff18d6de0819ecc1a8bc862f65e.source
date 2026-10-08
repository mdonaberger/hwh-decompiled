import sys
from capstone import *
from capstone.x86 import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    
    insts = list(md.disasm(code, 0))
    for i in range(len(insts)):
        if insts[i].mnemonic == 'stosb':
            # print window
            print(f"stosb at {hex(insts[i].address)}")

analyze_dll()
