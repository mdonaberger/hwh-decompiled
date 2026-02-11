//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:0c3b_FUN_10b0_0c3b.c
// Function: 10b0:0c3b_FUN_10b0_0c3b
// Address: 10b0:0c3b
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_0c3b at 10b0:0c3b */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_0c3b(void)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_28 [24];
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined1 *puStack_c;
  
  FUN_1000_41cb();
  if (*(long *)0x193c == 0) {
    uVar1 = 0;
  }
  else {
    puStack_c = local_28;
    uStack_e = 0x1000;
    uStack_10 = 0xc67;
    FUN_1000_156c();
    puStack_c = local_28;
    uStack_e = 0x1000;
    uStack_10 = 0xc77;
    uVar1 = FUN_10b0_0b5c();
  }
  return uVar1;
}



