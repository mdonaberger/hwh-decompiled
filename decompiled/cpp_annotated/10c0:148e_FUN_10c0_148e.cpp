//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c0:148e_FUN_10c0_148e.c
// Function: 10c0:148e_FUN_10c0_148e
// Address: 10c0:148e
// Segment: 10c0 - Code segment - Additional application functions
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

/* Function: FUN_10c0_148e at 10c0:148e */

bool __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c0_148e(undefined2 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10a0_1d2d(0);
  FUN_10a0_1a82(0x6c46,0x6761,param_1);
  uVar2 = 1;
  uVar1 = 0x10a0;
  FUN_10a0_1d2d();
  if (CONCAT22(uVar2,uVar1) != 0) {
    FUN_10c0_1450();
  }
  return CONCAT22(uVar2,uVar1) != 0;
}



