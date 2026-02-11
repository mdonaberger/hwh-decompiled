//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:03bd_FUN_10b0_03bd.c
// Function: 10b0:03bd_FUN_10b0_03bd
// Address: 10b0:03bd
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

/* Function: FUN_10b0_03bd at 10b0:03bd */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_03bd(undefined1 *param_1)

{
  ulong uVar1;
  undefined1 *puVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined1 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  local_8 = (undefined1 *)param_1;
  puVar2 = local_8 + 0x7c;
  _local_8 = param_1;
  while (local_8 < puVar2) {
    *_local_8 = 0;
    uVar1 = (ulong)_local_8 >> 0x10;
    _local_8 = (undefined1 *)CONCAT22((int)uVar1,local_8 + 1);
  }
  return;
}



