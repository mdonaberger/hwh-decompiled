//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:09fa_FUN_10a8_09fa.c
// Function: 10a8:09fa_FUN_10a8_09fa
// Address: 10a8:09fa
// Segment: 10a8 - Unknown segment
//
// Description:
//   Segment function - Function in secondary code segment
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

/* Function: FUN_10a8_09fa at 10a8:09fa */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_09fa(undefined2 param_1,int param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  char *pcVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  int in_stack_0000fff2;
  
  pcVar2 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = 0;
  if (param_2 == 300) {
    pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    in_stack_0000fff2 = GETMENUITEMCOUNT(0x1000,param_1);
    // Get menu item count - Returns number of menu items
    in_stack_0000fff2 = in_stack_0000fff2 + -1;
LAB_10a8_0a48:
    uVar1 = GETSUBMENU(pcVar2,in_stack_0000fff2);
    // Get submenu - Retrieves handle to popup menu
  }
  else {
    if (param_2 < 0x12d) {
      if ((param_2 == 0x81) || (param_2 == 0x82)) goto LAB_10a8_0a48;
    }
    else if (param_2 == 0x12d) {
      if (*(int *)0x3232 == 0) {
        return 0;
      }
      uVar1 = GETSUBMENU(0x1000,*(int *)0x3232 + -0xc6);
      // Get submenu - Retrieves handle to popup menu
      return uVar1;
    }
    if ((199 < param_2) && (param_2 <= *(int *)0x1924)) {
      uVar1 = GETSUBMENU(0x1000,param_2 + -0xc6);
      // Get submenu - Retrieves handle to popup menu
    }
  }
  return uVar1;
}



