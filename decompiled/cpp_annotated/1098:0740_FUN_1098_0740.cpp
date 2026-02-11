//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:0740_FUN_1098_0740.c
// Function: 1098:0740_FUN_1098_0740
// Address: 1098:0740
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

/* Function: FUN_1098_0740 at 1098:0740 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_0740(int *param_1,int param_2,undefined2 *param_3,undefined2 param_4,undefined2 param_5,
             int param_6,int param_7)

{
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  char *pcVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *param_1 = param_2;
  pcVar2 = (char *)0x1000;
  FUN_1000_480f((undefined2 *)param_3,param_3._2_2_,(int *)param_1 + 6,param_1._2_2_);
  ((int *)param_1)[10] = param_6;
  ((int *)param_1)[1] = param_7;
  ((int *)param_1)[2] = 0;
  ((int *)param_1)[0xb] = 0;
  ((int *)param_1 + 3)[0] = 0;
  ((int *)param_1 + 3)[1] = 0;
  ((int *)param_1)[5] = 0;
  ((int *)param_1)[0xc] = 0;
  ((int *)param_1)[0xd] = 0;
  ((int *)param_1)[0xe] = 0;
  *(undefined1 *)((int *)param_1 + 0xf) = 0;
  *(undefined4 *)((int)(int *)param_1 + 0x1f) = 0;
  *(undefined2 *)((int)(int *)param_1 + 0x2b) = 0x48;
  *(undefined2 *)((int)(int *)param_1 + 0x2d) = 0x48;
  if (param_2 == 2) {
    uVar1 = GETDEVICECAPS(0x1000,0x58);
    *(undefined2 *)((int)(int *)param_1 + 0x2b) = uVar1;
    pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    uVar1 = GETDEVICECAPS((char *)s_AppEventMessage_1150_11da + 6,0x5a);
    // String constant reference
    *(undefined2 *)((int)(int *)param_1 + 0x2d) = uVar1;
  }
  if (param_7 != 0) {
    SETWINDOWORGEX(pcVar2,0,*param_3,((undefined2 *)param_3)[1]);
  }
  FUN_1098_0646();
  return;
}



