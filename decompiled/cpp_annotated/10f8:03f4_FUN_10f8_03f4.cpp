//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f8:03f4_FUN_10f8_03f4.c
// Function: 10f8:03f4_FUN_10f8_03f4
// Address: 10f8:03f4
// Segment: 10f8 - Unknown segment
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

/* Function: FUN_10f8_03f4 at 10f8:03f4 */

uint __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10f8_03f4(int *param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  uint uVar3;
  long lVar4;
  uint uVar6;
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = *(int *)((int)*(undefined4 *)param_1 + 6) + 1;
  lVar4 = 0;
  uVar6 = 0xffff;
  if (0xff < iVar1) {
    iVar1 = 0xff;
  }
  for (uVar3 = 1; (int)uVar3 < iVar1; uVar3 = uVar3 + 1) {
    if (*(byte *)((int)param_4 + uVar3) == uVar3) {
      uVar5 = (undefined2)((ulong)lVar4 >> 0x10);
      lVar4 = CONCAT22(uVar5,param_3);
      iVar2 = FUN_10f8_0371(*param_1 + uVar3 * 8 + 10,((int *)param_1)[1],param_2,param_3,uVar5);
      if (iVar2 < lVar4) {
        lVar4 = (long)iVar2;
        uVar6 = uVar3;
      }
    }
  }
  return uVar6;
}



