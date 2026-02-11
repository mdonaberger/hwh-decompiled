//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:1b30_FUN_10e0_1b30.c
// Function: 10e0:1b30_FUN_10e0_1b30
// Address: 10e0:1b30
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

/* Function: FUN_10e0_1b30 at 10e0:1b30 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_1b30(undefined4 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(int *)0x7584 == 0 && *(int *)0x7586 == 0) {
    return 0;
  }
  *(int *)0x2036 = *(int *)0x2036 + 1;
  if (5 < *(int *)0x2036) {
    *(undefined2 *)0x2036 = 0;
  }
  FUN_10e0_0000((char *)s_RotPrepBufs___ld_bytes_1150_2564);
  // String constant reference
  *(undefined1 *)(*(int *)0x758c + 0x7724) = 0x70;
  *(undefined4 *)0x7588 = param_1;
  return (int)CONCAT31((int3)((ulong)param_1 >> 8),1);
}



