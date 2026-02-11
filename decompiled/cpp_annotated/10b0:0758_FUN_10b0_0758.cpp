//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:0758_FUN_10b0_0758.c
// Function: 10b0:0758_FUN_10b0_0758
// Address: 10b0:0758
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

/* Function: FUN_10b0_0758 at 10b0:0758 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_0758(undefined4 param_1,undefined4 param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(long *)0x1948 != 0) {
    FUN_1050_19ba((char *)s_already_have_deferred_unload_in_e_1150_1b51);
    // String constant reference
    if (*(int *)((int)*(undefined4 *)0x1948 + 0x20) == *(int *)((int)param_2 + 0x20)) {
      *(undefined2 *)((int)*(undefined4 *)0x1948 + 0x20) = 0;
    }
    FUN_10b0_06cc(0x1948);
  }
  *(undefined4 *)0x1948 = param_1;
  return;
}



