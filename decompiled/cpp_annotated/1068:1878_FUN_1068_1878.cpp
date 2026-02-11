//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:1878_FUN_1068_1878.c
// Function: 1068:1878_FUN_1068_1878
// Address: 1068:1878
// Segment: 1068 - Unknown segment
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

/* Function: FUN_1068_1878 at 1068:1878 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_1878(long param_1,long param_2)

{
  long *plVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  long local_c;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  param_2 = param_2 - *(long *)((int)param_1 + 0x21);
  if (param_2 == 0) {
    return;
  }
  *(undefined1 *)((int)param_1 + 0x42) = 1;
  for (local_c = param_1; local_c != 0; local_c = *(long *)((int)local_c + 8)) {
    uVar2 = (undefined2)((ulong)local_c >> 0x10);
    plVar1 = (long *)((int)local_c + 0x21);
    *plVar1 = *plVar1 + param_2;
  }
  return;
}



