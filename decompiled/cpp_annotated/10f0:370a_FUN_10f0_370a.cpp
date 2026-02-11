//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:370a_FUN_10f0_370a.c
// Function: 10f0:370a_FUN_10f0_370a
// Address: 10f0:370a
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_370a at 10f0:370a */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_370a(undefined2 param_1)

{
  int iVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FUN_10f0_2870(param_1);
  if (iVar1 != 0 || in_DX != 0) {
    FUN_10f0_36b8(iVar1,in_DX);
    // Register variable - x86 register passed by caller
  }
  return;
}



