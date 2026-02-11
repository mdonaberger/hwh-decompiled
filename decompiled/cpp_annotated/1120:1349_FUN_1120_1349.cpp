//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:1349_FUN_1120_1349.c
// Function: 1120:1349_FUN_1120_1349
// Address: 1120:1349
// Segment: 1120 - Code segment - Additional system functions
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

/* Function: FUN_1120_1349 at 1120:1349 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_1349(undefined4 *param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  uint uVar3;
  undefined2 *puVar4;
  ulong uVar5;
  undefined2 uVar6;
  long in_EDX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined4 uVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = FUN_1120_0e33(*(undefined2 *)param_1,*(undefined2 *)((int)(undefined4 *)param_1 + 2));
  uVar6 = (undefined2)in_EDX;
  uVar5 = (ulong)uVar3 | in_EDX << 0x10;
  puVar4 = (undefined2 *)FUN_1120_0d03(uVar5);
  if ((undefined2 *)CONCAT22(uVar6,puVar4) != (undefined2 *)0x0) {
    uVar1 = *(undefined2 *)CONCAT22(uVar6,puVar4);
    uVar7 = CONCAT22(puVar4[1],uVar1);
    puVar2 = (undefined2 *)*param_1;
    FUN_1120_103c(*puVar2,((undefined2 *)puVar2)[1],uVar1,puVar4[1],uVar5);
    *param_1 = uVar7;
    return 0;
  }
  return 0xff94;
}



