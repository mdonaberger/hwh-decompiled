//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:202a_FUN_10f0_202a.c
// Function: 10f0:202a_FUN_10f0_202a
// Address: 10f0:202a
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

/* Function: FUN_10f0_202a at 10f0:202a */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_202a(int *param_1)

{
  char cVar1;
  uint uVar2;
  undefined2 extraout_DX;
  int *piVar3;
  undefined2 uVar4;
  bool bVar5;
  long in_stack_00000010;
  undefined1 local_30 [32];
  char *pcStack_10;
  char *pcStack_e;
  undefined2 uStack_c;
  
  uVar2 = FUN_1000_41cb();
  if (*param_1 == 1) {
    bVar5 = true;
    param_1 = (int *)(ulong)uVar2;
  }
  else {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    piVar3 = (int *)param_1;
    if ((char)piVar3[1] == '\x01') {
      if ((*(long *)(piVar3 + 0x20) == 0) && (*(long *)(piVar3 + 0x22) == 0)) {
        *(undefined1 *)(piVar3 + 0x29) = 1;
        uStack_c = (char *)s_callback_deleted__op____d__chan___1150_208b + 0xd;
        // String constant reference
        FUN_1000_4a6b();
        uStack_c = local_30;
        pcStack_e = (char *)0x1000;
        pcStack_10 = (char *)s_callback_deleted__op____d__chan___1150_208b + 0x18;
        // String constant reference
        uVar4 = extraout_DX;
        cVar1 = FUN_1038_00d0();
        if (cVar1 == '\0') {
          uStack_c = (char *)0x1038;
          pcStack_e = (char *)s_callback_deleted__op____d__chan___1150_20b1 + 3;
          // String constant reference
          FUN_10f0_1ca9();
        }
        uStack_c = (char *)0x1038;
        pcStack_e = (char *)s_callback_deleted__op____d__chan___1150_20b1 + 0x10;
        // String constant reference
        FUN_1038_0105();
        _DAT_1038_20f1 = FUN_1110_18e5();
        DAT_1038_211b = uStack_c._1_1_;
        uStack_c = (char *)s_NewAnimation_1_1150_1109 + 7;
        // String constant reference
        pcStack_e = (char *)s_callback_deleted__op____d__chan___1150_20d7 + 0x11;
        // String constant reference
        _DAT_1038_20f3 = uVar4;
        FUN_1038_0131();
        bVar5 = in_stack_00000010 != 0;
        param_1 = (int *)0x0;
      }
      else {
        bVar5 = true;
      }
    }
    else {
      bVar5 = true;
      param_1 = (int *)(ulong)uVar2;
    }
  }
  return (int)CONCAT31((int3)((ulong)param_1 >> 8),bVar5);
}



