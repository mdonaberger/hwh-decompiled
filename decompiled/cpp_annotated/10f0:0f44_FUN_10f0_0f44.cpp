//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:0f44_FUN_10f0_0f44.c
// Function: 10f0:0f44_FUN_10f0_0f44
// Address: 10f0:0f44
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

/* Function: FUN_10f0_0f44 at 10f0:0f44 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_0f44(undefined4 param_1,undefined4 *param_2,long *param_3)

{
  uint *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  char *pcVar4;
  char *pcVar5;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar6;
  long *plVar7;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  char *pcVar8;
  undefined2 uVar9;
  char *pcVar10;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char *pcVar11;
  char *pcVar12;
  char *pcVar13;
  
  pcVar10 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  pcVar12 = (char *)0x0;
  pcVar4 = (char *)0x0;
  pcVar8 = (char *)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  pcVar5 = (char *)((long)*(int *)(iVar6 + 0x50) * *(long *)(iVar6 + 0xc));
  plVar7 = (long *)param_3;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  if (param_3 != (long *)0x0) {
    pcVar13 = (char *)pcVar5;
    pcVar12 = (char *)((ulong)pcVar5 >> 0x10);
    pcVar11 = (char *)0x1000;
    pcVar10 = (char *)0x10a8;
    uVar3 = FUN_10a8_03dd();
    pcVar5 = (char *)CONCAT22(pcVar13,pcVar11);
    *(undefined2 *)((int)plVar7 + 2) = in_DX;
    *(undefined2 *)param_3 = uVar3;
    if (*param_3 != 0) {
      pcVar12 = (char *)*(undefined2 *)((int)plVar7 + 2);
      uVar3 = (undefined2)*param_3;
      pcVar11 = (char *)0x10a8;
      pcVar10 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
      // String constant reference
      FUN_1120_0fd1();
      pcVar5 = (char *)CONCAT22(uVar3,pcVar11);
    }
  }
  pcVar11 = (char *)pcVar5;
  if (param_2 != (undefined4 *)0x0) {
    uVar3 = 0xfb9;
    pcVar12 = pcVar10;
    FUN_10f0_0b95();
    pcVar5 = (char *)CONCAT22(uVar3,pcVar11);
  }
  if ((*(long *)(iVar6 + 0x40) == 0) || ((*(byte *)(iVar6 + 0x53) & 1) == 0)) {
    if (*(long *)(iVar6 + 0x44) == 0) {
      if (*(long *)(iVar6 + 0x40) != 0) {
        uVar3 = FUN_10f0_0a51((char *)pcVar5);
        pcVar12 = (char *)((ulong)pcVar5 >> 0x10);
        pcVar5 = (char *)CONCAT22((char *)pcVar5,pcVar10);
        *(undefined2 *)(iVar6 + 0x4e) = in_DX;
        *(undefined2 *)(iVar6 + 0x4c) = uVar3;
        if (*(long *)(iVar6 + 0x4c) != -1) {
          FUN_10f0_0b3c(iVar6,pcVar8);
          puVar1 = (uint *)*(undefined4 *)0x2b38;
          pcVar10 = (char *)((*(int *)(iVar6 + 0x4e) + (uint)CARRY2(*(uint *)(iVar6 + 0x4c),*puVar1)
                             ) * 0x100 + ((uint *)puVar1)[1]);
          pcVar12 = pcVar10;
          pcVar4 = pcVar10;
          FUN_10f0_0ed7(iVar6,pcVar8,pcVar10);
          pcVar5 = (char *)CONCAT22(pcVar10,pcVar8);
        }
      }
    }
    else {
      if (*(long *)(iVar6 + 0x4c) == -1) {
        pcVar12 = (char *)s_GetSpriteImage_1150_2d56;
        // String constant reference
        uVar3 = unaff_SS;
        FUN_1050_19ba((char *)s_sprite_data_inconsistent_1150_2d3d);
        // String constant reference
        pcVar5 = (char *)CONCAT22(uVar3,pcVar12);
      }
      puVar1 = (uint *)*(undefined4 *)0x2b38;
      pcVar12 = (char *)(*(uint *)(iVar6 + 0x4c) + *puVar1);
      pcVar4 = (char *)((*(int *)(iVar6 + 0x4e) + (uint)CARRY2(*(uint *)(iVar6 + 0x4c),*puVar1)) *
                        0x100 + ((uint *)puVar1)[1]);
    }
  }
  else {
    pcVar12 = (char *)*(char **)*(undefined4 *)(iVar6 + 0x40);
    pcVar4 = (char *)((ulong)*(char **)*(undefined4 *)(iVar6 + 0x40) >> 0x10);
  }
  if ((((char *)CONCAT22(pcVar4,pcVar12) != (char *)0x0) && (param_3 != (long *)0x0)) &&
     (*param_3 != 0)) {
    puVar2 = (undefined2 *)*param_3;
    FUN_1120_103c((int)((ulong)pcVar5 >> 0x10),pcVar4,*puVar2,((undefined2 *)puVar2)[1],
                  (char *)pcVar5);
    FUN_1120_0fe6((int)*param_3,*(undefined2 *)((int)plVar7 + 2));
    pcVar12 = (char *)0x0;
    pcVar4 = (char *)0x0;
  }
  if (param_2 != (undefined4 *)0x0) {
    *param_2 = (char *)CONCAT22(pcVar4,pcVar12);
  }
  return;
}



