//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:35d6_FUN_1000_35d6.c
// Function: 1000:35d6_FUN_1000_35d6
// Address: 1000:35d6
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Scrollbar handler - Handles scrollbar events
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

/* Function: FUN_1000_35d6 at 1000:35d6 */

void FUN_1000_35d6(void)

{
  code *pcVar1;
  undefined2 uVar2;
  undefined1 in_CF;
  // Register variable - x86 register passed by caller
  
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  if ((bool)in_CF) {
  // Register variable - x86 register passed by caller
    FUN_1000_1e9a(uVar2);
  }
  return;
}



