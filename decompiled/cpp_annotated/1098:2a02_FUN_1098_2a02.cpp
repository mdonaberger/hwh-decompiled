//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:2a02_FUN_1098_2a02.c
// Function: 1098:2a02_FUN_1098_2a02
// Address: 1098:2a02
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_2a02 at 1098:2a02 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_2a02(uint *param_1)

{
  uint uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  uint uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1098_292c((uint *)param_1,param_1._2_2_);
  if (*(int *)((int)*(undefined4 *)0x1498 + 2) != 0) {
    if ((*(byte *)((int)(uint *)param_1 + 0x19) & 1) == 0) {
      if ((((uint *)param_1)[0xc] & 0x10) == 0) {
        SETBKMODE(0x1000,2);
        SETBKCOLOR((char *)s_AppEventMessage_1150_11da + 6,
        // String constant reference
                   ((uint *)param_1)[3] >> 8 | ((uint *)param_1)[4] & 0xff00,
                   ((uint *)param_1)[5] >> 8 | 0x200);
      }
      else {
        SETBKMODE(0x1000,1);
      }
      uVar1 = *param_1 >> 8 | ((uint *)param_1)[1] & 0xff00;
      uVar2 = ((uint *)param_1)[2] >> 8 | 0x200;
    }
    else {
      SETBKMODE(0x1000,2);
      SETBKCOLOR((char *)s_AppEventMessage_1150_11da + 6,0,0);
      // String constant reference
      uVar1 = 0xffff;
      uVar2 = 0xff;
    }
    SETTEXTCOLOR((char *)s_AppEventMessage_1150_11da + 6,uVar1,uVar2);
    // String constant reference
  }
  return;
}



