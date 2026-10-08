import sys
from capstone import *
from capstone.x86 import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = True
    
    for i in md.disasm(code, 0):
        if '0x38306d49' in i.op_str:
            print("Found Im08 at 0x%x:\t%s\t%s" % (i.address, i.mnemonic, i.op_str))

analyze_dll()
