import sys
from capstone import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    
    for i in md.disasm(code, 0):
        if i.mnemonic == 'cbw':
            print(f"{hex(i.address)}: cbw")

analyze_dll()
