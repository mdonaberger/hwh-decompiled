//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1118:10f5_FUN_1118_10f5.c
// Function: 1118:10f5_FUN_1118_10f5
// Address: 1118:10f5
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

/* Function: FUN_1118_10f5 at 1118:10f5 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1118_10f5(undefined2 *param_1,undefined2 *param_2,undefined2 *param_3)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  puVar2 = (undefined2 *)param_3;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  puVar3 = (undefined2 *)param_2;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined2 *)param_1;
  uVar1 = FUN_1118_101f(puVar4[1],puVar3[1],puVar3[3],puVar2[1],puVar2[3]);
  puVar4[1] = uVar1;
  uVar1 = FUN_1118_101f(puVar4[3],puVar3[1],puVar3[3],puVar2[1],puVar2[3]);
  puVar4[3] = uVar1;
  uVar1 = FUN_1118_101f(*param_1,*param_2,puVar3[2],*param_3,puVar2[2]);
  *param_1 = uVar1;
  uVar1 = FUN_1118_101f(puVar4[2],*param_2,puVar3[2],*param_3,puVar2[2]);
  puVar4[2] = uVar1;
  return;
}



