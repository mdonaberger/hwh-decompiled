//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1e9a_FUN_1000_1e9a.c
// Function: 1000:1e9a_FUN_1000_1e9a
// Address: 1000:1e9a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Timer callback - Called when timer expires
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

/* Function: FUN_1000_1e9a at 1000:1e9a */

undefined2 FUN_1000_1e9a(int param_1)

{
  if (param_1 < 0) {
    if (-DAT_1150_4818 == param_1 || -param_1 < DAT_1150_4818) {
    // Data reference: segment 1150 (Data segment - Global data and strings)
      DAT_1150_0030 = -param_1;
      // Data reference: segment 1150 (Data segment - Global data and strings)
      DAT_1150_4614 = 0xffff;
      // Data reference: segment 1150 (Data segment - Global data and strings)
      return 0xffff;
    }
  }
  else if (param_1 < 0x59) goto LAB_1000_1eae;
  param_1 = 0x57;
LAB_1000_1eae:
  DAT_1150_4614 = param_1;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  DAT_1150_0030 = (int)*(char *)(param_1 + 0x4616);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return 0xffff;
}



