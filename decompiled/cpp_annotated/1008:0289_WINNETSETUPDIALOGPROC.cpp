//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1008:0289_WINNETSETUPDIALOGPROC.c
// Function: 1008:0289_WINNETSETUPDIALOGPROC
// Address: 1008:0289
// Segment: 1008 - Unknown segment
//
// Description:
//   Application function - Part of Hollywood High game logic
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

/* Function: WINNETSETUPDIALOGPROC at 1008:0289 */

undefined2 __stdcall16far
WINNETSETUPDIALOGPROC(undefined2 param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1000_41cb();
  uVar2 = 0;
  if (param_4 == 0x110) {
    SETDLGITEMTEXT();
    // Set dialog item text - Sets control text
    SETDLGITEMTEXT();
    // Set dialog item text - Sets control text
    uVar2 = 1;
  }
  else if (param_4 == 0x111) {
    switch(param_3) {
    case 1:
      GETDLGITEMTEXT();
      // Get dialog item text - Retrieves control text
      iVar1 = OPENFILE();
      if (iVar1 == -1) {
        MESSAGEBOX();
        // Message box - Displays modal dialog with text to user
      }
      else {
        FUN_1000_156c();
        WRITEPRIVATEPROFILESTRING();
        ENDDIALOG();
        // End dialog - Terminates dialog box
      }
      uVar2 = 1;
      break;
    case 2:
      ENDDIALOG();
      // End dialog - Terminates dialog box
      uVar2 = 1;
      break;
    case 3:
      FUN_1000_1410();
      GETDLGITEMTEXT();
      // Get dialog item text - Retrieves control text
      iVar1 = GETOPENFILENAME();
      if (iVar1 != 0) {
        SETDLGITEMTEXT();
        // Set dialog item text - Sets control text
      }
      uVar2 = 1;
      break;
    case 4:
      MESSAGEBOX();
      // Message box - Displays modal dialog with text to user
      uVar2 = 1;
    }
  }
  return uVar2;
}



