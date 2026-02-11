//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:0000_FUN_1110_0000.c
// Function: 1110:0000_FUN_1110_0000
// Address: 1110:0000
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Application exit handler - Clean shutdown procedure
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

/* Function: FUN_1110_0000 at 1110:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_0000(long param_1,long param_2,long param_3,long param_4,long param_5)

{
                    /* Segment:    35
                       Offset:     00062200
                       Length:     1c7a
                       Min Alloc:  1c7a
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb();
  FUN_1000_156c();
  if (param_1 != 0) {
    FUN_1000_14b6();
  }
  if (param_2 != 0) {
    FUN_1000_14b6();
  }
  if (param_3 != 0) {
    FUN_1000_14b6();
  }
  if (param_4 != 0) {
    FUN_1000_14b6();
  }
  if (param_5 != 0) {
    FUN_1000_14b6();
  }
  FUN_1000_14b6();
  MESSAGEBOX();
  // Message box - Displays modal dialog with text to user
  return;
}



