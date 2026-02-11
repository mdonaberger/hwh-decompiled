//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:63a6_FUN_10f0_63a6.c
// Function: 10f0:63a6_FUN_10f0_63a6
// Address: 10f0:63a6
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

/* Function: FUN_10f0_63a6 at 10f0:63a6 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_63a6(void)

{
  undefined4 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_c;
  
  pcVar3 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(long *)0x88a2 != 0) {
    local_c = *(long *)((int)*(undefined4 *)0x88a2 + 4);
    while (local_c != *(long *)0x88a2) {
      uVar2 = (undefined2)((ulong)local_c >> 0x10);
      pcVar4 = pcVar3;
      if (*(long *)((int)local_c + 0x10) != 0) {
        local_c = *(long *)((int)local_c + 0x10);
        pcVar4 = (char *)0x1098;
        FUN_1098_202b(local_c);
      }
      uVar2 = (undefined2)local_c;
      pcVar3 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
      // String constant reference
      local_c = CONCAT22(pcVar4,0x6401);
      FUN_1120_0833(uVar2);
    }
    *(undefined2 *)0x88a6 = 0;
    uVar1 = *(undefined4 *)0x88a2;
    *(undefined4 *)*(undefined4 *)0x88a2 = uVar1;
    *(undefined4 *)((int)*(undefined4 *)0x88a2 + 4) = uVar1;
  }
  return;
}



