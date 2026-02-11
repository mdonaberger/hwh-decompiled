//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:05d6_FUN_10e0_05d6.c
// Function: 10e0:05d6_FUN_10e0_05d6
// Address: 10e0:05d6
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_05d6 at 10e0:05d6 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_05d6(int param_1)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 == 0) {
    for (iVar3 = 1; iVar3 < 5; iVar3 = iVar3 + 1) {
      for (iVar2 = 0; iVar2 < 6; iVar2 = iVar2 + 1) {
        *(undefined2 *)(iVar2 * 10 + iVar3 * 2 + 0x75b0) = 0;
        iVar1 = iVar2 * 0x14 + iVar3 * 4;
        *(undefined2 *)(iVar1 + 0x75ee) = 0;
        *(undefined2 *)(iVar1 + 0x75ec) = 0;
      }
    }
  }
  else {
    for (iVar3 = 0; iVar3 < 6; iVar3 = iVar3 + 1) {
      *(undefined2 *)(iVar3 * 10 + param_1 * 2 + 0x75b0) = 0;
      iVar2 = iVar3 * 0x14 + param_1 * 4;
      *(undefined2 *)(iVar2 + 0x75ee) = 0;
      *(undefined2 *)(iVar2 + 0x75ec) = 0;
    }
  }
  for (iVar3 = 0; iVar3 < 0x1e; iVar3 = iVar3 + 1) {
    if ((param_1 == 0) || (*(int *)(iVar3 * 8 + 0x774a) == param_1)) {
      *(undefined2 *)(iVar3 * 8 + 0x7746) = 0;
      *(undefined2 *)(iVar3 * 8 + 0x7744) = 0;
      *(undefined2 *)(iVar3 * 8 + 0x774a) = 0;
      *(undefined2 *)(iVar3 * 8 + 0x7748) = 0;
    }
  }
  return;
}



