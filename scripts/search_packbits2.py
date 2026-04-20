import sys
from capstone import *
from capstone.x86 import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    
    # We look for rep movsb AND rep stosb in the same window of 50 instructions
    
    insts = list(md.disasm(code, 0))
    for i in range(len(insts)):
        if insts[i].mnemonic == 'rep movsb':
            # look around for rep stosb
            for j in range(max(0, i-50), min(len(insts), i+50)):
                if insts[j].mnemonic == 'rep stosb':
                    print(f"Candidate window near {hex(insts[i].address)}: rep movsb and rep stosb")
                    break

analyze_dll()
