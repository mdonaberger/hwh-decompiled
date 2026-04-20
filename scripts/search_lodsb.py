import sys
from capstone import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    
    insts = list(md.disasm(code, 0))
    for i in range(len(insts)):
        if insts[i].mnemonic == 'lodsb':
            for j in range(i+1, min(i+10, len(insts))):
                if insts[j].mnemonic in ('cbw', 'neg', 'test', 'cmp'):
                    if 'al' in insts[j].op_str:
                        print(f"Match around {hex(insts[i].address)}: {insts[j].mnemonic} {insts[j].op_str}")

analyze_dll()
