//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:139c_FUN_1110_139c.c
// Function: 1110:139c_FUN_1110_139c
// Address: 1110:139c
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1110_139c at 1110:139c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_139c(int param_1)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = GETDC(0x1000,0);
  // Get DC - Retrieves device context for window
  if (param_1 != 0) {
    iVar2 = GETSYSTEMPALETTEUSE((char *)s_AppEventMessage_1150_11da + 6,uVar1);
    // String constant reference
    if (iVar2 == 1) {
      SETSYSTEMPALETTEUSE((char *)s_AppEventMessage_1150_11da + 6,2);
      // String constant reference
      *(undefined1 *)0x3424 = 1;
      goto LAB_1110_13f1;
    }
  }
  if ((param_1 == 0) && (*(char *)0x3424 != '\0')) {
    SETSYSTEMPALETTEUSE((char *)s_AppEventMessage_1150_11da + 6,1);
    // String constant reference
    *(undefined1 *)0x3424 = 0;
  }
LAB_1110_13f1:
  RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,uVar1);
  // Release DC - Releases device context
  // String constant reference
  return;
}



