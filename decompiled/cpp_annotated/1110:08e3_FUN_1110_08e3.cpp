//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:08e3_FUN_1110_08e3.c
// Function: 1110:08e3_FUN_1110_08e3
// Address: 1110:08e3
// Segment: 1110 - Secondary code segment - System initialization and window management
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

/* Function: FUN_1110_08e3 at 1110:08e3 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_08e3(undefined4 param_1)

{
  char cVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(int *)0x3306 == 0) {
    if (*(int *)((int)param_1 + 2) == 0x12) {
      *(undefined1 *)0x341e = 1;
    }
    else {
      cVar1 = FUN_1028_00b9((int)param_1,param_1._2_2_);
      if ((cVar1 == '\0') && (cVar1 = FUN_1110_088a((int)param_1,param_1._2_2_), cVar1 == '\0')) {
        TRANSLATEMESSAGE(0x1028,(int)param_1);
        // Translate message - Translates virtual key messages to character messages
        DISPATCHMESSAGE((char *)s_AppEventMessage_1150_11da + 6,(int)param_1);
        // Dispatch message - Dispatches message to window procedure
        // String constant reference
      }
    }
  }
  else {
    iVar2 = ISDIALOGMESSAGE(0x1000,(int)param_1,param_1._2_2_);
    // Is dialog message - Checks if message is for dialog box
    if (iVar2 == 0) {
      TRANSLATEMESSAGE((char *)s_AppEventMessage_1150_11da + 6,(int)param_1);
      // Translate message - Translates virtual key messages to character messages
      // String constant reference
      DISPATCHMESSAGE((char *)s_AppEventMessage_1150_11da + 6,(int)param_1);
      // Dispatch message - Dispatches message to window procedure
      // String constant reference
    }
  }
  return;
}



