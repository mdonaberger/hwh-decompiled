import sys
from capstone import *
from capstone.x86 import *

def analyze_dll():
    with open('iso_extract/MAIN16.DLL', 'rb') as f:
        code = f.read()

    md = Cs(CS_ARCH_X86, CS_MODE_16)
    md.detail = True
    
    # Let's search for functions containing lodsb and cmp with 0x80 or 0101
    
    start_addr = 0
    instructions = []
    for i in md.disasm(code, 0):
        instructions.append(i)
        
    for i in range(len(instructions)):
        if instructions[i].mnemonic == 'cbw' or (instructions[i].mnemonic == 'cmp' and '0x80' in instructions[i].op_str):
            # check surroundings for lodsb and stosb/movsb
            has_lodsb = False
            has_rep = False
            for j in range(max(0, i-50), min(len(instructions), i+50)):
                if instructions[j].mnemonic == 'lodsb':
                    has_lodsb = True
                if 'rep' in instructions[j].mnemonic or 'stosb' in instructions[j].mnemonic or 'movsb' in instructions[j].mnemonic:
                    has_rep = True
            
            if has_lodsb and has_rep:
                print(f"Candidate found around 0x{instructions[i].address:x}")

analyze_dll()
