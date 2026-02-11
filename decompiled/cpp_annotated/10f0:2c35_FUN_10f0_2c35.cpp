//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:2c35_FUN_10f0_2c35.c
// Function: 10f0:2c35_FUN_10f0_2c35
// Address: 10f0:2c35
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_2c35 at 10f0:2c35 */

int __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10f0_2c35(undefined2 param_1,undefined2 param_2,long param_3,undefined2 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_3 == 0) {
    uVar1 = FUN_10f0_2a32(param_4);
    param_3 = CONCAT22(in_DX,uVar1);
  }
  iVar3 = (int)param_3;
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  if ((param_3 != 0) && ((*(char *)(iVar3 + 2) != '\x01' || (*(long *)(iVar3 + 0x44) == 0)))) {
    FUN_10f0_202a(iVar3,uVar1);
  }
  if ((param_3 == 0) || (*(char *)(iVar3 + 2) != '\x01')) {
    FUN_10f0_2bb0(param_1,param_2);
  }
  else {
    FUN_10f0_2cdb(param_1,param_2,iVar3,uVar1);
  }
  if (param_3 != 0) {
    uVar2 = FUN_1110_18e5();
    *(undefined2 *)(iVar3 + 0x2a) = in_DX;
    *(undefined2 *)(iVar3 + 0x28) = uVar2;
  }
  return iVar3;
}



