//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:094a_FUN_1030_094a.c
// Function: 1030:094a_FUN_1030_094a
// Address: 1030:094a
// Segment: 1030 - Code segment - Additional application functions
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

/* Function: FUN_1030_094a at 1030:094a */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1030_094a(long param_1)

{
  long lVar1;
  uint uVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  bool bVar5;
  long local_2a;
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  local_2a = param_1;
  while (local_2a != 0) {
    uVar4 = (undefined2)((ulong)local_2a >> 0x10);
    iVar3 = (int)local_2a;
    lVar1 = *(long *)(iVar3 + 8);
    FUN_1030_0000(iVar3,uVar4);
    if (*(int *)(iVar3 + 0x10) == 1) {
      FUN_1070_0b21(*(undefined2 *)(iVar3 + 0x3c),*(undefined2 *)(iVar3 + 0x3e));
    }
    bVar5 = local_2a != 0;
    local_2a = lVar1;
    if (bVar5) {
      uVar2 = FUN_1138_030b(0);
      *(long *)0x10 = *(long *)0x10 + (ulong)uVar2;
      (*(code *)*(undefined2 *)_DAT_0003_0003)
                ((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,3);
                // String constant reference
    }
  }
  *(undefined2 *)0x14 = local_26;
  return;
}



