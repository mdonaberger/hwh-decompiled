//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1050:1d9c_FUN_1050_1d9c.c
// Function: 1050:1d9c_FUN_1050_1d9c
// Address: 1050:1d9c
// Segment: 1050 - Code segment - Additional application functions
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

/* Function: FUN_1050_1d9c at 1050:1d9c */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1050_1d9c(int *param_1,int *param_2)

{
  byte bVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  bVar1 = (byte)((uint)*param_1 >> 8);
  if (*param_1 != *param_2) {
    return (uint)bVar1 << 8;
  }
  return CONCAT11(bVar1,1);
}



