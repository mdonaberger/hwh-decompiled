//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:04e9_FUN_1110_04e9.c
// Function: 1110:04e9_FUN_1110_04e9
// Address: 1110:04e9
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Module verification - Verifies application modules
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

/* Function: FUN_1110_04e9 at 1110:04e9 */

bool __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_04e9(void)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FINDWINDOW(0x1000,0,(char *)s_Mac_Window_1150_3c1e);
  // Find window - Searches for window by class name/title
  // String constant reference
  if (iVar1 != 0) {
    iVar2 = iVar1;
    SHOWWINDOW((char *)s_AppEventMessage_1150_11da + 6,9);
    // Show window - Sets window visibility state
    // String constant reference
    BRINGWINDOWTOTOP((char *)s_AppEventMessage_1150_11da + 6,iVar1,iVar2);
    // Bring window to top - Brings window to foreground
    // String constant reference
    SETACTIVEWINDOW((char *)s_AppEventMessage_1150_11da + 6,iVar1);
    // Set active window - Activates specified window
    // String constant reference
  }
  return iVar1 != 0;
}



