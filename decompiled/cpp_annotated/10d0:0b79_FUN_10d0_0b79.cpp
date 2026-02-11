//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:0b79_FUN_10d0_0b79.c
// Function: 10d0:0b79_FUN_10d0_0b79
// Address: 10d0:0b79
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

/* Function: FUN_10d0_0b79 at 10d0:0b79 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_0b79(undefined4 param_1,undefined2 param_2,int param_3)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int *piVar3;
  char cVar4;
  int iVar5;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if (*(int *)(iVar5 + 0x10) == param_3) {
    cVar4 = FUN_10d0_0a4e(iVar5,uVar6,1);
    if (cVar4 != '\0') {
      uVar1 = *(undefined2 *)(iVar5 + 0xe);
      puVar2 = (undefined2 *)*(undefined2 *)(iVar5 + 0xc);
      *(int *)(iVar5 + 0xc) = *(int *)(iVar5 + 0xc) + 2;
      *puVar2 = param_2;
      FUN_10d0_08d2(iVar5,uVar6,param_2);
    }
  }
  else {
    cVar4 = FUN_10d0_0a4e(iVar5,uVar6,3);
    if (cVar4 != '\0') {
      if (*(int *)(iVar5 + 0x10) != 0x7fff) {
        uVar1 = *(undefined2 *)(iVar5 + 0xe);
        puVar2 = (undefined2 *)*(undefined2 *)(iVar5 + 0xc);
        *(int *)(iVar5 + 0xc) = *(int *)(iVar5 + 0xc) + 2;
        *puVar2 = 0x7fff;
      }
      uVar1 = *(undefined2 *)(iVar5 + 0xe);
      piVar3 = (int *)*(undefined2 *)(iVar5 + 0xc);
      *(int *)(iVar5 + 0xc) = *(int *)(iVar5 + 0xc) + 2;
      *piVar3 = param_3;
      uVar1 = *(undefined2 *)(iVar5 + 0xe);
      puVar2 = (undefined2 *)*(undefined2 *)(iVar5 + 0xc);
      *(int *)(iVar5 + 0xc) = *(int *)(iVar5 + 0xc) + 2;
      *puVar2 = param_2;
      FUN_10d0_0843(iVar5,uVar6,param_2,param_3);
    }
    *(int *)(iVar5 + 0x10) = param_3;
  }
  return;
}



