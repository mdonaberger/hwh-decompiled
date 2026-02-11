//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:3a24_FUN_1000_3a24.c
// Function: 1000:3a24_FUN_1000_3a24
// Address: 1000:3a24
// Segment: 1000 - Main code segment - Core application logic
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

/* Function: FUN_1000_3a24 at 1000:3a24 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_3a24(void)

{
  int in_AX;
  // Register variable - x86 register passed by caller
  byte in_CL;
  // Register variable - x86 register passed by caller
  
  if (in_CL < 0x10) {
  // Register variable - x86 register passed by caller
    return in_AX << (in_CL & 0x1f);
    // Register variable - x86 register passed by caller
  }
  return 0;
}



