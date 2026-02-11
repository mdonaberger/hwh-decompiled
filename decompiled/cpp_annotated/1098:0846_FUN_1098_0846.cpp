//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:0846_FUN_1098_0846.c
// Function: 1098:0846_FUN_1098_0846
// Address: 1098:0846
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

/* Function: FUN_1098_0846 at 1098:0846 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_0846(undefined2 param_1,undefined2 param_2,int *param_3,undefined2 param_4,
             undefined2 param_5,int param_6)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar6;
  int iVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = GETDC(0x1000,0);
  // Get DC - Retrieves device context for window
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  piVar5 = (int *)param_3;
  iVar2 = piVar5[3] - piVar5[1];
  iVar3 = piVar5[2] - *param_3;
  iVar4 = CREATECOMPATIBLEDC((char *)s_AppEventMessage_1150_11da + 6,iVar1,iVar3,iVar2);
  // String constant reference
  FUN_1098_0740(param_1,param_2,1,piVar5,uVar6,param_4,param_5,0,iVar4);
  if (param_6 == 1) {
    iVar3 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6,0,1,1,iVar3);
    // String constant reference
    iVar7 = iVar2;
  }
  else {
    iVar7 = iVar1;
    iVar3 = CREATECOMPATIBLEBITMAP((char *)s_AppEventMessage_1150_11da + 6,iVar3,iVar2);
    // String constant reference
  }
  FUN_1098_06f9(param_1,param_2,iVar3,iVar7);
  RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,iVar1);
  // Release DC - Releases device context
  // String constant reference
  if ((iVar3 == 0) || (iVar4 == 0)) {
    uVar6 = 0;
  }
  else {
    uVar6 = 1;
  }
  return uVar6;
}



