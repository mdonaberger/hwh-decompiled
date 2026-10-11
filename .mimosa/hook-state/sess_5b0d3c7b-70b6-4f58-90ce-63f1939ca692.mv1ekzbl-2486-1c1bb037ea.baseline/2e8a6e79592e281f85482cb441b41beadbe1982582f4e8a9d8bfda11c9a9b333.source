import sys
from capstone import *
from capstone.x86 import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = True
    
    for i in md.disasm(code, 0):
        # We look for a call to 0x4be70
        if i.mnemonic in ('call', 'lcall') and '4be70' in i.op_str:
            print("0x%x:\t%s\t%s" % (i.address, i.mnemonic, i.op_str))

analyze_dll()
