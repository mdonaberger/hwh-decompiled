import sys
from capstone import *
from capstone.x86 import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = True
    
    # We will disassemble from 0x2b000 to 0x2d000
    for i in md.disasm(code[0x2b000:0x2d000], 0x2b000):
        if '0x2c' in i.op_str:
            print("0x%x:\t%s\t%s" % (i.address, i.mnemonic, i.op_str))

analyze_dll()
