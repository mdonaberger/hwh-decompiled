//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:08ae_FUN_1020_08ae.c
// Function: 1020:08ae_FUN_1020_08ae
// Address: 1020:08ae
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_08ae at 1020:08ae */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_08ae(undefined4 param_1,int param_2,int param_3)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1020_0779((int)param_1,param_1._2_2_);
  *(int *)((int)param_1 + 0x1a) = *(int *)((int)param_1 + 0x1a) + param_2;
  *(int *)((int)param_1 + 0x18) = *(int *)((int)param_1 + 0x18) + param_3;
  return;
}



