//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f8:02b6_FUN_10f8_02b6.c
// Function: 10f8:02b6_FUN_10f8_02b6
// Address: 10f8:02b6
// Segment: 10f8 - Unknown segment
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

/* Function: FUN_10f8_02b6 at 10f8:02b6 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f8_02b6(int *param_1)

{
  ulong uVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  long *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 == (int *)0x0) {
    return;
  }
  _local_8 = (long *)CONCAT22(((int *)param_1)[1],(long *)(*param_1 + 4));
  for (iVar2 = 0; iVar2 < **(int **)param_1; iVar2 = iVar2 + 1) {
    if (*_local_8 != 0) {
      *_local_8 = 0;
    }
    uVar1 = (ulong)_local_8 >> 0x10;
    _local_8 = (long *)CONCAT22((int)uVar1,local_8 + 1);
  }
  **(undefined2 **)param_1 = 0;
  return;
}



