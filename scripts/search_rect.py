import sys
from capstone import *
from capstone.x86 import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    
    insts = list(md.disasm(code, 0))
    for i in range(len(insts)):
        # Look for [bx+6] or [si+6] etc
        if '+ 6]' in insts[i].op_str and 'mov' in insts[i].mnemonic:
            # check if previous instructions read +4, +2, etc
            has_4 = False
            has_2 = False
            for j in range(max(0, i-10), i):
                if '+ 4]' in insts[j].op_str: has_4 = True
                if '+ 2]' in insts[j].op_str: has_2 = True
            if has_4 and has_2:
                print(f"Rect read found near {hex(insts[i].address)}")

analyze_dll()
