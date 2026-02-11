//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:0772_FUN_10d0_0772.c
// Function: 10d0:0772_FUN_10d0_0772
// Address: 10d0:0772
// Segment: 10d0 - Code segment - Additional application functions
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

/* Function: FUN_10d0_0772 at 10d0:0772 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_0772(int *param_1,int param_2,int param_3)

{
  int *piVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int *piVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  piVar1 = (int *)FUN_10d0_0f03((int *)param_1,param_1._2_2_);
  piVar2 = (int *)CONCAT22(in_DX,piVar1);
  if (piVar2 != (int *)0x0) {
    for (; *piVar2 != 0x7fff; piVar2 = (int *)CONCAT22(uVar3,(int *)piVar2 + 1)) {
      *piVar2 = *piVar2 + param_3;
      piVar2 = (int *)CONCAT22((int)((ulong)piVar2 >> 0x10),(int *)piVar2 + 1);
      while( true ) {
        uVar3 = (undefined2)((ulong)piVar2 >> 0x10);
        if (*piVar2 == 0x7fff) break;
        *piVar2 = *piVar2 + param_2;
        piVar2 = (int *)CONCAT22(uVar3,(int *)piVar2 + 1);
      }
    }
    FUN_10d0_101a((int *)param_1,param_1._2_2_);
  }
  FUN_1118_0cfe(*param_1 + 2,((int *)param_1)[1],param_2,param_3);
  return;
}



