//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c0:0b96_FUN_10c0_0b96.c
// Function: 10c0:0b96_FUN_10c0_0b96
// Address: 10c0:0b96
// Segment: 10c0 - Code segment - Additional application functions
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

/* Function: FUN_10c0_0b96 at 10c0:0b96 */

int __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10c0_0b96(undefined2 param_1,undefined2 param_2,int param_3,long param_4,undefined4 param_5)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  long lVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FUN_10c0_0afc(param_1,param_2,(undefined2)param_4,param_4._2_2_,param_5);
  if (iVar1 == 0) {
    uVar4 = 0x1dc9;
    uVar2 = FUN_1000_12cc((undefined2)param_4,param_4._2_2_,0x1dc9);
    iVar1 = -0x27;
    lVar3 = CONCAT22(in_DX,uVar2);
    while (lVar3 != 0) {
      if (param_3 == 1) {
        if (lVar3 != param_4) {
          iVar1 = FUN_1000_15dc((int)lVar3);
          FUN_1120_103c(iVar1 + 1,0,(undefined2)param_4,param_4._2_2_);
        }
        return 0;
      }
      uVar2 = FUN_1000_12cc(0,uVar4);
      param_3 = param_3 + -1;
      lVar3 = CONCAT22(in_DX,uVar2);
    }
  }
  return iVar1;
}



