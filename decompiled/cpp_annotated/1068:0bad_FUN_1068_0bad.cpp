//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:0bad_FUN_1068_0bad.c
// Function: 1068:0bad_FUN_1068_0bad
// Address: 1068:0bad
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

/* Function: FUN_1068_0bad at 1068:0bad */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_0bad(undefined4 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  int local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  _local_8 = *(long *)((int)param_1 + 8);
  while ((_local_8 != 0 &&
         (uVar1 = (undefined2)((ulong)_local_8 >> 0x10), *(char *)(local_8 + 0x18) != '\0'))) {
    _local_8 = *(long *)(local_8 + 8);
  }
  return local_8;
}



