import sys
from capstone import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    
    insts = list(md.disasm(code, 0))
    for i in range(len(insts)):
        if insts[i].mnemonic == 'stosb':
            for j in range(max(0, i-40), min(len(insts), i+40)):
                if insts[j].mnemonic == 'lodsb':
                    print(f"lodsb + stosb near {hex(insts[i].address)}")
                    break

analyze_dll()
