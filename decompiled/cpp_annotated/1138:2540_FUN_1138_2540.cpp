//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:2540_FUN_1138_2540.c
// Function: 1138:2540_FUN_1138_2540
// Address: 1138:2540
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   File operations - Runtime file I/O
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

/* Function: FUN_1138_2540 at 1138:2540 */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1138_2540(int param_1)

{
  int iVar1;
  undefined2 *puVar2;
  int *piVar3;
  undefined2 *puVar4;
  int iVar5;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 extraout_DX;
  undefined2 uVar6;
  undefined2 extraout_DX_00;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char *pcVar9;
  undefined4 uVar10;
  
  pcVar9 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  puVar7 = &stack0xfffe;
  iVar5 = FUN_1000_1b2b();
  *(undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar5 + 8) + 6) =
       *(undefined2 *)(param_1 + 0xe);
  iVar5 = FUN_1000_1b2b();
  *(undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar5 + 8) + 8) =
       *(undefined2 *)(param_1 + 0x10);
  uVar6 = *(undefined2 *)(param_1 + 8);
  while ((*(int *)(puVar7 + -6) != 0 && (*(int *)(puVar7 + -6) != *(int *)(puVar7 + 6)))) {
    *(undefined2 *)(puVar7 + -0x12) = *(undefined2 *)(puVar7 + -6);
    *(undefined2 *)(puVar7 + -8) =
         *(undefined2 *)((int)*(undefined4 *)(puVar7 + -4) + *(int *)(puVar7 + -0x12));
    *(int *)(puVar7 + -0x12) = *(int *)(puVar7 + -0x12) + 2;
    *(undefined2 *)(puVar7 + -0x10) =
         *(undefined2 *)((int)*(undefined4 *)(puVar7 + -4) + *(int *)(puVar7 + -0x12));
    *(int *)(puVar7 + -0x12) = *(int *)(puVar7 + -0x12) + 2;
    *(undefined2 *)(*(int *)(puVar7 + 4) + 0xc) = *(undefined2 *)(puVar7 + -8);
    switch(*(undefined2 *)(puVar7 + -0x10)) {
    case 0:
      uVar8 = (undefined2)((ulong)*(undefined4 *)(puVar7 + -4) >> 0x10);
      iVar5 = (int)*(undefined4 *)(puVar7 + -4) + *(int *)(puVar7 + -0x12);
      uVar6 = *(undefined2 *)(iVar5 + 4);
      *(undefined2 *)&DAT_1150_8e0e = *(undefined2 *)(iVar5 + 6);
      // Data reference: segment 1150 (Data segment - Global data and strings)
      *(undefined2 *)&DAT_1150_8e0c = uVar6;
      // Data reference: segment 1150 (Data segment - Global data and strings)
      *(undefined2 *)(*(int *)(puVar7 + 4) + 0x12) = 1;
      (*(code *)*(undefined2 *)&DAT_1150_8e0c)
      // Data reference: segment 1150 (Data segment - Global data and strings)
                ((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20);
                // String constant reference
      *(undefined2 *)(*(int *)(puVar7 + 4) + 0x12) = 0;
      uVar6 = extraout_DX;
      break;
    case 4:
      *(int *)(puVar7 + -0x12) = *(int *)(puVar7 + -0x12) + 4;
      iVar5 = FUN_1000_1b2b();
      puVar2 = (undefined2 *)*(undefined4 *)(iVar5 + 8);
      uVar6 = *puVar2;
      *(undefined2 *)(puVar7 + -0x18) = ((undefined2 *)puVar2)[1];
      *(undefined2 *)(puVar7 + -0x1a) = uVar6;
      while( true ) {
        piVar3 = *(int **)(puVar7 + -0x1a);
        iVar5 = ((int *)piVar3)[1];
        iVar1 = *piVar3;
        *(int *)(puVar7 + -0x14) = iVar5;
        *(int *)(puVar7 + -0x16) = iVar1;
        if ((iVar1 == 0 && iVar5 == 0) ||
           ((*(int *)((int)*(undefined4 *)(puVar7 + -0x16) + 0x24) == *(int *)(puVar7 + 4) &&
            (*(int *)((int)*(undefined4 *)(puVar7 + -0x16) + 0x2a) == *(int *)(puVar7 + -6)))))
        break;
        uVar6 = *(undefined2 *)(puVar7 + -0x16);
        *(undefined2 *)(puVar7 + -0x18) = *(undefined2 *)(puVar7 + -0x14);
        *(undefined2 *)(puVar7 + -0x1a) = uVar6;
      }
      puVar2 = *(undefined2 **)(puVar7 + -0x16);
      uVar6 = *puVar2;
      puVar4 = *(undefined2 **)(puVar7 + -0x1a);
      ((undefined2 *)puVar4)[1] = ((undefined2 *)puVar2)[1];
      *puVar4 = uVar6;
      FUN_1138_1fd0(*(undefined2 *)(puVar7 + -0x16),*(undefined2 *)(puVar7 + -0x14));
      puVar2 = (undefined2 *)((int)*(undefined4 *)(puVar7 + -0x16) + 0x1a);
      (*(code *)*puVar2)(0x1000,*(undefined2 *)(puVar7 + -0x16),*(undefined2 *)(puVar7 + -0x14));
      uVar6 = extraout_DX_00;
      break;
    case 5:
      *(undefined2 *)(puVar7 + -0x1c) =
           *(undefined2 *)((int)*(undefined4 *)(puVar7 + -4) + *(int *)(puVar7 + -0x12));
      *(int *)(puVar7 + -0x12) = *(int *)(puVar7 + -0x12) + 2;
      uVar6 = *(undefined2 *)((int)*(undefined4 *)(puVar7 + -4) + *(int *)(puVar7 + -0x12));
      *(char **)(puVar7 + -0x1e) = pcVar9;
      *(undefined2 *)(puVar7 + -0x20) = uVar6;
      uVar6 = *(undefined2 *)(puVar7 + -0x20);
      *(undefined2 *)(puVar7 + -0x1e) = *(undefined2 *)(puVar7 + -2);
      *(undefined2 *)(puVar7 + -0x20) = uVar6;
      uVar10 = FUN_1138_31b7(*(undefined2 *)(puVar7 + -0x20),*(undefined2 *)(puVar7 + -0x1e),
                             *(int *)(puVar7 + -0x1c) + *(int *)(puVar7 + -0xe),
                             *(int *)(puVar7 + -0x1c) + *(int *)(puVar7 + -0xe) >> 0xf,
                             *(undefined2 *)(puVar7 + 4),*(undefined2 *)(puVar7 + -10));
      uVar6 = (undefined2)((ulong)uVar10 >> 0x10);
      *(int *)(puVar7 + -0xe) = (int)uVar10;
    }
    *(undefined2 *)(puVar7 + -6) = *(undefined2 *)(puVar7 + -8);
  }
  return;
}



