//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1118:0d34_FUN_1118_0d34.c
// Function: 1118:0d34_FUN_1118_0d34
// Address: 1118:0d34
// Segment: 1118 - Unknown segment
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

/* Function: FUN_1118_0d34 at 1118:0d34 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1118_0d34(int *param_1,int *param_2,int *param_3)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  int *piVar4;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int *)param_1;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  piVar3 = (int *)param_2;
  if (piVar2[1] < piVar3[1]) {
    iVar1 = piVar2[1];
  }
  else {
    iVar1 = piVar3[1];
  }
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  piVar4 = (int *)param_3;
  piVar4[1] = iVar1;
  if (piVar3[3] < piVar2[3]) {
    iVar1 = piVar2[3];
  }
  else {
    iVar1 = piVar3[3];
  }
  piVar4[3] = iVar1;
  if (*param_1 < *param_2) {
    iVar1 = *param_1;
  }
  else {
    iVar1 = *param_2;
  }
  *param_3 = iVar1;
  if (piVar3[2] < piVar2[2]) {
    iVar1 = piVar2[2];
  }
  else {
    iVar1 = piVar3[2];
  }
  piVar4[2] = iVar1;
  return;
}



