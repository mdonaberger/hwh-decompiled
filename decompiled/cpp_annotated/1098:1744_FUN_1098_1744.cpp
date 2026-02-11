//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:1744_FUN_1098_1744.c
// Function: 1098:1744_FUN_1098_1744
// Address: 1098:1744
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_1744 at 1098:1744 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_1744(int *param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*param_1 != 0) {
    if (*param_1 == 2) {
      uVar1 = (undefined2)((ulong)param_1 >> 0x10);
      FUN_1098_14d0(((int *)param_1)[1],((int *)param_1)[2]);
    }
    else {
      FUN_1098_125e(0,0,0,0);
    }
    *param_1 = 0;
  }
  return;
}



