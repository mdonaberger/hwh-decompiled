//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1048:1d3a_FUN_1048_1d3a.c
// Function: 1048:1d3a_FUN_1048_1d3a
// Address: 1048:1d3a
// Segment: 1048 - Unknown segment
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

/* Function: FUN_1048_1d3a at 1048:1d3a */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1048_1d3a(undefined2 param_1)

{
  uint uVar1;
  int iVar2;
  undefined1 extraout_AH;
  undefined1 uVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  int iVar4;
  
  uVar1 = FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  switch(param_1) {
  case 2:
    iVar4 = 0;
    iVar2 = LOADCURSOR(0x1048,0x7f00);
    // Load cursor - Loads cursor from resources
    uVar3 = (undefined1)((uint)iVar2 >> 8);
    break;
  case 3:
    iVar4 = 0;
    iVar2 = LOADCURSOR(0x1048,0x7f01);
    // Load cursor - Loads cursor from resources
    uVar3 = (undefined1)((uint)iVar2 >> 8);
    break;
  case 4:
    iVar2 = LOADCURSOR(0x1048,(char *)s_rotateCursor_1150_1238,unaff_SS);
    // Load cursor - Loads cursor from resources
    // String constant reference
    uVar3 = (undefined1)((uint)iVar2 >> 8);
    iVar4 = iVar2;
    break;
  case 5:
    iVar4 = 0;
    iVar2 = LOADCURSOR(0x1048,0x7f02);
    // Load cursor - Loads cursor from resources
    uVar3 = (undefined1)((uint)iVar2 >> 8);
    break;
  default:
    return uVar1 & 0xff00;
  case 7:
    iVar4 = *(int *)0x341c;
    iVar2 = LOADCURSOR(0x1048,(char *)s_dragCursor_1150_1245,unaff_SS);
    // Load cursor - Loads cursor from resources
    // String constant reference
    uVar3 = (undefined1)((uint)iVar2 >> 8);
  }
  if (iVar2 != 0) {
    SETCURSOR((char *)s_AppEventMessage_1150_11da + 6,iVar2,iVar4);
    // Set cursor - Sets cursor shape
    // String constant reference
    uVar3 = extraout_AH;
  }
  return CONCAT11(uVar3,1);
}



