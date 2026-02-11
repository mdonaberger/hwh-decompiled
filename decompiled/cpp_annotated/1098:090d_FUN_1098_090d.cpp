//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:090d_FUN_1098_090d.c
// Function: 1098:090d_FUN_1098_090d
// Address: 1098:090d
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

/* Function: FUN_1098_090d at 1098:090d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_090d(int *param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  
  pcVar1 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar3 = 0;
  FUN_1098_055f((int *)param_1,param_1._2_2_,0);
  if ((((int *)param_1)[1] != 0) && (((int *)param_1)[0xb] != 0)) {
    iVar3 = ((int *)param_1)[1];
    pcVar1 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    SELECTOBJECT(0x1000,((int *)param_1)[0xb]);
  }
  pcVar2 = pcVar1;
  if (((int *)param_1)[2] != 0) {
    pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    DELETEOBJECT(pcVar1,((int *)param_1)[2],iVar3);
  }
  pcVar1 = pcVar2;
  if ((((int *)param_1)[1] != 0) && (((int *)param_1)[0xe] != 0)) {
    pcVar1 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    SELECTOBJECT(pcVar2,((int *)param_1)[0xe]);
  }
  pcVar2 = pcVar1;
  if (((int *)param_1)[0xd] != 0) {
    pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    DELETEOBJECT(pcVar1,((int *)param_1)[0xd],iVar3);
  }
  if ((*param_1 == 1) && (((int *)param_1)[1] != 0)) {
    DELETEOBJECT(pcVar2,((int *)param_1)[1]);
  }
  if (*(long *)((int)(int *)param_1 + 0x1f) != 0) {
    FUN_1128_0060(*(undefined2 *)((int)(int *)param_1 + 0x1f),
                  *(undefined2 *)((int)(int *)param_1 + 0x21));
  }
  if (*(long *)((int *)param_1 + 3) != 0) {
    FUN_1120_0ddd(((int *)param_1)[3],((int *)param_1)[4]);
  }
  if (((int *)param_1)[10] != 0) {
    iVar3 = ((int *)param_1)[10];
    FUN_1098_0c5b((int *)param_1,param_1._2_2_);
    FUN_1128_0f5f(iVar3,0);
    FUN_1128_0e85();
  }
  return;
}



