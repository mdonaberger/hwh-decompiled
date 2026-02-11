//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:123c_FUN_1128_123c.c
// Function: 1128:123c_FUN_1128_123c
// Address: 1128:123c
// Segment: 1128 - Code segment - Additional system functions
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

/* Function: FUN_1128_123c at 1128:123c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_123c(undefined4 param_1,undefined1 param_2,undefined2 ****param_3)

{
  undefined2 ***pppuVar1;
  int iVar2;
  int iVar3;
  undefined2 ****ppppuVar4;
  undefined2 ***unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  undefined2 ****ppppuVar6;
  undefined2 ***unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 ****ppppuVar7;
  undefined2 ****local_c;
  
  FUN_1000_41cb();
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  pppuVar1 = (undefined2 ***)*(undefined2 *)(iVar3 + 5);
  local_c = &local_c;
  GETWINDOWRECT(0x1000);
  ppppuVar6 = (undefined2 ****)((ulong)param_3 >> 0x10);
  ppppuVar4 = (undefined2 ****)param_3;
  ppppuVar4[1] = local_c;
  ppppuVar4[3] = pppuVar1;
  *param_3 = unaff_SS;
  ppppuVar4[2] = unaff_SI;
  local_c = ppppuVar4;
  iVar2 = GETMENU((char *)s_AppEventMessage_1150_11da + 6,pppuVar1);
  // Get menu - Retrieves menu handle for window
  // String constant reference
  FUN_1128_1109(pppuVar1,iVar2 != 0);
  ppppuVar4[1] = local_c;
  ppppuVar4[3] = pppuVar1;
  *param_3 = ppppuVar6;
  ppppuVar4[2] = unaff_SI;
  iVar2 = CONCAT11((char)((uint)unaff_SI >> 8),param_2);
  ppppuVar7 = ppppuVar4;
  local_c = ppppuVar6;
  FUN_1128_1109(pppuVar1,iVar2,ppppuVar4);
  local_c = (undefined2 ****)-iVar2;
  FUN_1118_0cfe(ppppuVar4,ppppuVar6,-(int)ppppuVar7);
  local_c = ppppuVar6;
  FUN_1098_1192(*(undefined2 *)(iVar3 + 7),*(undefined2 *)(iVar3 + 9),ppppuVar4);
  local_c = ppppuVar6;
  FUN_1098_1192(*(undefined2 *)(iVar3 + 7),*(undefined2 *)(iVar3 + 9),ppppuVar4 + 2);
  return;
}



