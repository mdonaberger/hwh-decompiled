//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:2781_FUN_10e0_2781.c
// Function: 10e0:2781_FUN_10e0_2781
// Address: 10e0:2781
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

/* Function: FUN_10e0_2781 at 10e0:2781 */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_2781(uint param_1)

{
  uint unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 **local_c;
  
  FUN_1000_41cb();
  if (param_1 == 0) {
    return 0;
  }
  local_c = &local_c;
  WAVEOUTGETPOSITION(0x1000,8);
  return unaff_SS >> 1 | (uint)((param_1 & 1) != 0) << 0xf;
}



