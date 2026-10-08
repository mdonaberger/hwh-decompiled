import sys
from capstone import *
from capstone.x86 import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = True
    
    # We will look for sequences of LODSB, REP MOVSB, REP STOSB in the same function/block
    # Function rough boundaries: starts with push bp / mov bp, sp.
    
    current_func = -1
    has_lodsb = False
    has_rep_movsb = False
    has_rep_stosb = False
    has_cmp_80 = False
    
    for i in md.disasm(code, 0):
        if i.mnemonic == 'push' and i.op_str == 'bp':
            # Check if previous had the traits
            if has_lodsb and has_rep_movsb and has_rep_stosb:
                print(f"Possible PackBits func ending at {i.address:x}, starting at {current_func:x}")
            
            current_func = i.address
            has_lodsb = False
            has_rep_movsb = False
            has_rep_stosb = False
            has_cmp_80 = False
            
        if i.mnemonic == 'lodsb':
            has_lodsb = True
        if 'rep movsb' in f"{i.prefix} {i.mnemonic} {i.op_str}":
            has_rep_movsb = True
        elif i.mnemonic == 'movsb':
            has_rep_movsb = True # Sometimes capstone separates rep and movsb
        if 'rep stosb' in f"{i.prefix} {i.mnemonic} {i.op_str}":
            has_rep_stosb = True
        elif i.mnemonic == 'stosb':
            has_rep_stosb = True
        if i.mnemonic == 'cmp' and '0x80' in i.op_str:
            has_cmp_80 = True

analyze_dll()
