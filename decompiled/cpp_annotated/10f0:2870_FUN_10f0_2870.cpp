//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:2870_FUN_10f0_2870.c
// Function: 10f0:2870_FUN_10f0_2870
// Address: 10f0:2870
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

/* Function: FUN_10f0_2870 at 10f0:2870 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_2870(int param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((param_1 < 1) || (30999 < param_1)) {
    FUN_1050_19ba((char *)s_sprite_id_invalid_1150_2e0b);
    // String constant reference
  }
  else {
    param_1 = FUN_1000_3a24();
    param_1 = param_1 + *(int *)0x884a;
  }
  return param_1;
}



