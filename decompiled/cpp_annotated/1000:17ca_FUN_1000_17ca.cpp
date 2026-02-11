//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:17ca_FUN_1000_17ca.c
// Function: 1000:17ca_FUN_1000_17ca
// Address: 1000:17ca
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Notification handler - Handles window notifications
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

/* Function: FUN_1000_17ca at 1000:17ca */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_17ca(void)

{
  if (DAT_1150_8e22 == (code *)0x0 && DAT_1150_8e24 == 0) {
  // Data reference: segment 1150 (Data segment - Global data and strings)
    FUN_1000_16a2();
  }
  (*DAT_1150_8e22)();
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return;
}



