//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:292c_FUN_1098_292c.c
// Function: 1098:292c_FUN_1098_292c
// Address: 1098:292c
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

/* Function: FUN_1098_292c at 1098:292c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_292c(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  char *pcVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char *pcVar4;
  
  pcVar3 = (char *)0x1000;
  pcVar4 = (char *)s_Unable_to_load_sound__d__d_1150_2922 + 0x1c;
  // String constant reference
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(int *)((int)*(undefined4 *)0x1498 + 2) != 0) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    if ((*(int *)(iVar1 + 0xc) == 0) && (*(int *)(iVar1 + 0xe) == 0xc)) {
      iVar1 = 0;
    }
    else {
      pcVar4 = (char *)*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x2d);
      iVar1 = FUN_1098_283b(iVar1,uVar2,*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x2b),pcVar4);
    }
    if (iVar1 == 0) {
      if (*(int *)((int)*(undefined4 *)0x1498 + 0x1c) != 0) {
        pcVar4 = (char *)*(undefined2 *)((int)*(undefined4 *)0x1498 + 2);
        pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
        // String constant reference
        SELECTOBJECT(0x1000,*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1c));
        *(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1c) = 0;
      }
    }
    else {
      pcVar4 = (char *)*(undefined2 *)((int)*(undefined4 *)0x1498 + 2);
      pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      uVar2 = SELECTOBJECT(0x1000,iVar1);
      if (*(int *)((int)*(undefined4 *)0x1498 + 0x1c) == 0) {
        *(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1c) = uVar2;
      }
    }
    if (*(int *)((int)*(undefined4 *)0x1498 + 0x1a) != 0) {
      DELETEOBJECT(pcVar3,*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1a),pcVar4);
    }
    *(int *)((int)*(undefined4 *)0x1498 + 0x1a) = iVar1;
  }
  return;
}



