//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:0106_FUN_1000_0106.c
// Function: 1000:0106_FUN_1000_0106
// Address: 1000:0106
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   System initialization helper - Called during app startup sequence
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

/* Function: FUN_1000_0106 at 1000:0106 */

void FUN_1000_0106(void)

{
  code *pcVar1;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  FUN_1000_4a0c();
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  return;
}



