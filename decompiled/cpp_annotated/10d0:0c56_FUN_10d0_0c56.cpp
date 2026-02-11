//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:0c56_FUN_10d0_0c56.c
// Function: 10d0:0c56_FUN_10d0_0c56
// Address: 10d0:0c56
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

/* Function: FUN_10d0_0c56 at 10d0:0c56 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_0c56(undefined4 param_1,undefined2 param_2,int param_3)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  char cVar3;
  int iVar4;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if (*(int *)(iVar4 + 0x10) == 0x7fff) {
    cVar3 = FUN_10d0_0a4e(iVar4,uVar5,param_3 + 1);
    if (cVar3 != '\0') {
      uVar1 = *(undefined2 *)(iVar4 + 0xe);
      puVar2 = (undefined2 *)*(undefined2 *)(iVar4 + 0xc);
      *(int *)(iVar4 + 0xc) = *(int *)(iVar4 + 0xc) + 2;
      *puVar2 = param_2;
      *(undefined2 *)(iVar4 + 0x10) = param_2;
      return *(undefined2 *)(iVar4 + 0xc);
    }
  }
  return 0;
}



