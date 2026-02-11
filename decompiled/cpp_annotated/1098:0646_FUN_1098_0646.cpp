//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:0646_FUN_1098_0646.c
// Function: 1098:0646_FUN_1098_0646
// Address: 1098:0646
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

/* Function: FUN_1098_0646 at 1098:0646 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_0646(undefined4 param_1,long param_2)

{
  char cVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = 0;
  if (param_2 != 0) {
    FUN_10a8_06c8(&param_2);
  }
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(long *)(iVar2 + 6) != 0) {
    FUN_1120_162f(*(undefined2 *)(iVar2 + 6),*(undefined2 *)(iVar2 + 8));
  }
  *(long *)(iVar2 + 6) = param_2;
  if (param_2 != 0) {
    cVar1 = FUN_1098_015b((undefined2)param_2,(int)((ulong)param_2 >> 0x10));
    if (cVar1 != '\0') {
      FUN_10f8_0695((undefined2)param_2,param_2._2_2_,0x6358);
    }
    uVar3 = FUN_1120_1f68((undefined2)param_2,param_2._2_2_,1,0);
  }
  FUN_1098_055f(iVar2,uVar4,uVar3);
  return (undefined2)param_2;
}



