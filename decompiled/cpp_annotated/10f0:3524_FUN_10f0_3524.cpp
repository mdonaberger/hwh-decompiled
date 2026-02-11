//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:3524_FUN_10f0_3524.c
// Function: 10f0:3524_FUN_10f0_3524
// Address: 10f0:3524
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

/* Function: FUN_10f0_3524 at 10f0:3524 */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_3524(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(long *)(iVar2 + 0x40) != 0) {
    if (*(long *)(iVar2 + 0x40) != 0) {
      uVar1 = FUN_1138_030b(0);
      *(long *)0x10 = *(long *)0x10 + (ulong)uVar1;
      (*(code *)*(undefined2 *)_DAT_0003_0003)
                ((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,3);
                // String constant reference
    }
    *(undefined4 *)(iVar2 + 0x40) = 0;
  }
  *(undefined2 *)0x14 = local_26;
  return;
}



