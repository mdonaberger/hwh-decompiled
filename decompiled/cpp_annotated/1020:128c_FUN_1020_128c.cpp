//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:128c_FUN_1020_128c.c
// Function: 1020:128c_FUN_1020_128c
// Address: 1020:128c
// Segment: 1020 - Code segment - Additional application functions
//
// Description:
//   Segment function - Function in secondary code segment
//
// Architecture Notes:
//   - 16-bit Windows 3.10 NE format (New Executable)
//   - Protected mode with segment:offset addressing
//   - Windows 3.1 API (WINPROCS near/far calling conventions)
//   - DAT_<seg>_<off> = Global data variables
//   - s_<name>_<seg>_<off> = String constants
//
// Refinement:
//   - Added Windows API documentation
//   - Added inline comments for data references
//   - Preserved original logic and structure
//   - Annotated calling conventions
//
// ========================================================================
//

/* Function: FUN_1020_128c at 1020:128c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_128c(undefined2 param_1,undefined2 param_2,long param_3)

{
  char cVar1;
  int iVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb();
  for (iVar2 = 0; iVar2 < *(int *)0x5656; iVar2 = iVar2 + 1) {
    FUN_1000_480f(iVar2 * 0x10 + 0x5660);
    if (param_3 == 0) {
      cVar1 = '\x01';
    }
    else {
      cVar1 = FUN_1118_0de0(&stack0xfff4);
    }
    if (cVar1 != '\0') {
      FUN_10f0_1651(*(undefined2 *)(iVar2 * 0x10 + 0x5658),*(undefined2 *)(iVar2 * 0x10 + 0x565a),
                    *(undefined4 *)(iVar2 * 0x10 + 0x565c),param_1);
    }
  }
  return;
}



