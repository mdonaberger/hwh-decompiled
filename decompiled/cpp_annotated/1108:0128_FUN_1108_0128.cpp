//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1108:0128_FUN_1108_0128.c
// Function: 1108:0128_FUN_1108_0128
// Address: 1108:0128
// Segment: 1108 - Unknown segment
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

/* Function: FUN_1108_0128 at 1108:0128 */

int * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1108_0128(undefined4 param_1,int param_2)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined4 local_c;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  local_c = (int *)*(undefined4 *)((int)param_1 + 0x10);
  iVar3 = 0;
  while( true ) {
    uVar1 = *(undefined4 *)((int)param_1 + 0xc);
    if (*(int *)((int)uVar1 + 4) <= iVar3) {
      return (int *)0x0;
    }
    piVar2 = (int *)local_c;
    local_c = (int *)CONCAT22(local_c._2_2_,(int *)((int)(int *)local_c + *local_c + 2));
    if ((*(long *)(piVar2 + 2) != 0) && (**(int **)(piVar2 + 2) == param_2)) break;
    iVar3 = iVar3 + 1;
  }
  return piVar2;
}



