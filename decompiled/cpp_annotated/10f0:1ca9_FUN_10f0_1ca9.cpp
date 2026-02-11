//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:1ca9_FUN_10f0_1ca9.c
// Function: 10f0:1ca9_FUN_10f0_1ca9
// Address: 10f0:1ca9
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

/* Function: FUN_10f0_1ca9 at 10f0:1ca9 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_1ca9(undefined4 param_1)

{
  uint uVar1;
  undefined4 uVar2;
  uint *puVar3;
  uint *puVar4;
  undefined2 uVar5;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar6;
  int iVar7;
  char *pcVar8;
  undefined2 uVar9;
  char *pcVar10;
  bool bVar11;
  undefined1 local_46 [40];
  undefined4 local_1e;
  undefined4 local_1a;
  char *local_16;
  undefined4 local_14;
  int iStack_e;
  uint *puVar12;
  
  FUN_1000_41cb();
  local_16 = (char *)FUN_10a0_16cf();
  pcVar10 = (char *)0x10a0;
  FUN_10a0_1745();
  pcVar8 = (char *)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  if ((*(byte *)(iVar6 + 0x53) & 1) == 0) {
    FUN_10f0_3498();
  }
  puVar4 = (uint *)FUN_10f0_1c55();
  puVar12 = (uint *)CONCAT22(in_DX,puVar4);
  if (puVar12 == (uint *)0x0) {
    if (*(char *)(iVar6 + 2) != '\x02') {
      *(undefined4 *)(iVar6 + 0x40) = 0;
      *(undefined4 *)(iVar6 + 0xc) = 0;
      *(undefined4 *)(iVar6 + 0x10) = 0;
      *(undefined2 *)(iVar6 + 0x50) = 0;
      iVar6 = FUN_10a0_15b0();
      if ((iVar6 != -0xc0) && (iVar6 = FUN_10a0_15b0(), iVar6 != 0)) {
        local_14 = (uint *)CONCAT22(local_46,0x10a0);
        local_16 = (char *)0x2002;
        FUN_1000_32f7();
        local_14 = (uint *)CONCAT22(iVar6,(uint *)0x1000);
        local_16 = (char *)s__scrollbar_1150_200b + 8;
        // String constant reference
        FUN_1038_0167();
      }
    }
  }
  else {
    if (*(char *)((int)*(undefined4 *)puVar12 + 10) == '\x01') {
      local_1a = puVar12;
      if (*(long *)(iVar6 + 8) == 0) {
        pcVar10 = (char *)0x10a8;
        uVar9 = in_DX;
        uVar5 = FUN_10a8_03dd();
        local_1e = CONCAT22(uVar9,uVar5);
        if (local_1e != 0) {
          local_14 = (uint *)0x10a81d73;
          FUN_1000_480f();
          uVar9 = (undefined2)((ulong)*(undefined4 *)local_1a >> 0x10);
          iVar7 = (int)*(undefined4 *)local_1a;
          uVar1 = *(uint *)(iVar7 + 0x24);
          local_14 = (uint *)CONCAT22((*(int *)(iVar7 + 0x26) + (uint)CARRY2(uVar1,*local_1a)) *
                                      0x100 + ((uint *)local_1a)[1],uVar1 + *local_1a);
          local_16 = (char *)0x1000;
          pcVar10 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
          // String constant reference
          local_1a = (uint *)CONCAT22((char *)s_configuration_1150_1dad + 8,(uint *)local_1a);
          // String constant reference
          FUN_1120_103c();
          *(long *)(iVar6 + 8) = local_1e;
        }
      }
      local_14 = (uint *)CONCAT22(pcVar10,(char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc +
      // String constant reference
                                          0x1b);
      FUN_1120_0e6c();
    }
    *(int *)(iVar6 + 0x50) = (*(int *)((int)*(undefined4 *)puVar12 + 6) * 8 + 0x1f) / 0x20 << 2;
    uVar2 = *(undefined4 *)((int)*(undefined4 *)puVar12 + 4);
    iStack_e = (int)((ulong)uVar2 >> 0x10);
    *(long *)(iVar6 + 0x10) = (long)iStack_e;
    iVar7 = (int)uVar2;
    *(long *)(iVar6 + 0xc) = (long)iVar7;
    if ((*(byte *)(iVar6 + 0x53) & 2) == 0) {
      puVar3 = (uint *)**(undefined4 **)puVar12;
      local_14._0_2_ = (uint *)puVar3;
      local_14 = puVar3;
      if (((uint *)local_14 != (uint *)0x0) ||
         (local_14._2_2_ = (int)((ulong)puVar3 >> 0x10), bVar11 = local_14._2_2_ != 0, bVar11)) {
        *(undefined4 *)(iVar6 + 0x14) = puVar3;
      }
    }
    else {
      *(int *)(iVar6 + 0x16) = -iStack_e / 2;
      *(int *)(iVar6 + 0x14) = -iVar7 / 2;
      *(byte *)(iVar6 + 0x53) = *(byte *)(iVar6 + 0x53) & 0xfd;
    }
    if ((*(byte *)(iVar6 + 0x53) & 1) == 0) {
      *(undefined4 *)(iVar6 + 0x40) = puVar12;
    }
    else {
      uVar9 = *(undefined2 *)((int)*(undefined4 *)puVar12 + 4);
      if (*(long *)(iVar6 + 0x40) == 0) {
        uVar5 = FUN_10a8_03dd();
        *(undefined2 *)(iVar6 + 0x42) = uVar9;
        *(undefined2 *)(iVar6 + 0x40) = uVar5;
        FUN_1038_022a();
      }
      else {
        FUN_1120_0fe6();
        local_14 = (uint *)&UNK_1120_1ef7;
        FUN_10a8_03b1();
      }
      FUN_10a8_06fa();
      FUN_10a8_06fa();
      local_14 = (uint *)0x10a81f65;
      FUN_1120_0e33();
      local_14 = (uint *)CONCAT22(in_DX,puVar4);
      local_1a = (uint *)CONCAT22(iVar6,(char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8);
      // String constant reference
      local_1e = CONCAT22(0x1f7a,(undefined2)local_1e);
      local_16 = pcVar8;
      FUN_10f0_0dda();
      FUN_1120_0fe6();
      FUN_1120_0fe6();
      FUN_10c0_1450();
    }
  }
  FUN_10a0_1745();
  return;
}



