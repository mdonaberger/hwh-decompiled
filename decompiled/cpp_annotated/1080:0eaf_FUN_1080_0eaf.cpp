//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:0eaf_FUN_1080_0eaf.c
// Function: 1080:0eaf_FUN_1080_0eaf
// Address: 1080:0eaf
// Segment: 1080 - Code segment - Additional application functions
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

/* Function: FUN_1080_0eaf at 1080:0eaf */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_0eaf(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FUN_10c0_053c(param_1,param_2);
  if (((iVar1 < 0) || (0x13 < iVar1)) ||
     (*(int *)(iVar1 * 8 + 0x61e6) == 0 && *(int *)(iVar1 * 8 + 0x61e8) == 0)) {
    FUN_1050_19ba((char *)s_GetPopupId_returned_invalid_id_1150_13a0);
    // String constant reference
  }
  else {
    FUN_1080_0dac(param_1,param_2);
    FUN_10c0_04d7(param_1,param_2);
    *(undefined2 *)(iVar1 * 8 + 0x61e8) = 0;
    *(undefined2 *)(iVar1 * 8 + 0x61e6) = 0;
  }
  return;
}



