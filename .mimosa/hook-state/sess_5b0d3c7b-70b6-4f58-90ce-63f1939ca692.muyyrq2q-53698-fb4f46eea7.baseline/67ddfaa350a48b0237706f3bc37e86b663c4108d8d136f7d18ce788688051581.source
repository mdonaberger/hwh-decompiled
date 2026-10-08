import sys
from capstone import *

def disasm_file(filename, offset, length):
    with open(filename, 'rb') as f:
        f.seek(offset)
        code = f.read(length)
    
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    for i in md.disasm(code, offset):
        print("0x%x:\t%s\t%s" % (i.address, i.mnemonic, i.op_str))

disasm_file('iso_extract/MAIN16.DLL', 0x2152, 0x27cb - 0x2152)
