import sys
from capstone import *
from capstone.x86 import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = True
    
    # Just a small sample to find where rects or 0x2c offsets are parsed
    for i in md.disasm(code, 0):
        if '0x2c' in i.op_str and ('bx' in i.op_str or 'si' in i.op_str or 'di' in i.op_str or 'bp' in i.op_str):
            pass # Too many to print, let's filter for 0x2c used as an offset like [bx + 0x2c]
        if '+ 0x2c]' in i.op_str:
            print("0x%x:\t%s\t%s" % (i.address, i.mnemonic, i.op_str))

analyze_dll()
