//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1112_FUN_1000_1112.c
// Function: 1000:1112_FUN_1000_1112
// Address: 1000:1112
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Sound mixer - Mixes audio channels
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

/* Function: FUN_1000_1112 at 1000:1112 */

uint FUN_1000_1112(uint param_1)

{
  if (((-0x1345 < (int)param_1) && ((int)param_1 < 0x1345)) && (param_1 != 0)) {
    if ((int)param_1 < 0) {
      param_1 = -param_1;
    }
    if (param_1 >> 4 == 0) {
      param_1 = 0;
    }
    else {
      param_1 = param_1 >> 0xd;
    }
  }
  return param_1;
}



