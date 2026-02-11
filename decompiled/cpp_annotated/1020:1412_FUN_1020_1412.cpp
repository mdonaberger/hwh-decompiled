//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:1412_FUN_1020_1412.c
// Function: 1020:1412_FUN_1020_1412
// Address: 1020:1412
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_1412 at 1020:1412 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_1412(int param_1)

{
  int iVar1;
  long *plVar2;
  undefined4 uVar3;
  int *piVar4;
  byte extraout_AH;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  uint uVar8;
  undefined1 extraout_AH_00;
  undefined1 extraout_AH_01;
  undefined1 uVar10;
  long lVar9;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined1 *puVar11;
  char *pcVar13;
  char *unaff_SS;
  // Register variable - x86 register passed by caller
  long local_1e;
  undefined4 local_16;
  undefined4 local_12;
  undefined1 uVar16;
  char *pcVar14;
  undefined2 uVar15;
  char *pcVar17;
  long *plVar18;
  ulong uVar12;
  
  FUN_1000_41cb();
  uVar15 = 0;
  uVar16 = 0;
  *(undefined4 *)0x5700 = 0;
  *(undefined1 *)0x5704 = 0;
  if (*(long *)0x5648 != 0) {
    if (param_1 == 0) {
      uVar5 = FUN_1110_18e5();
      local_16 = CONCAT22(in_DX,uVar5);
      local_1e = 0;
      plVar18 = (long *)(long *)*(undefined4 *)0x5648;
      uVar5 = (undefined2)((ulong)*(undefined4 *)0x5648 >> 0x10);
      do {
        if ((((*(int *)((int)plVar18 + 0x32) == 0) && (*(char *)((int)plVar18 + 0x31) == '\0')) &&
            (*(int *)((int)plVar18 + 0x1e) != 0)) &&
           (lVar9 = local_16 - *(long *)((int)plVar18 + 0x3a), local_1e < lVar9)) {
          local_1e = lVar9;
        }
        plVar2 = *(long **)CONCAT22(uVar5,plVar18);
        plVar18 = (long *)plVar2;
        uVar5 = (undefined2)((ulong)plVar2 >> 0x10);
      } while (plVar2 != (long *)*(long *)0x5648);
      if (0 < local_1e) {
        plVar18 = (long *)(long *)*(undefined4 *)0x5648;
        uVar5 = (undefined2)((ulong)*(undefined4 *)0x5648 >> 0x10);
        do {
          if ((*(int *)((int)plVar18 + 0x32) == 0) && (*(char *)((int)plVar18 + 0x31) == '\0')) {
            *(long *)((int)plVar18 + 0x3a) = *(long *)((int)plVar18 + 0x3a) + local_1e;
          }
          plVar2 = *(long **)CONCAT22(uVar5,plVar18);
          plVar18 = (long *)plVar2;
          uVar5 = (undefined2)((ulong)plVar2 >> 0x10);
        } while (plVar2 != (long *)*(long *)0x5648);
      }
      local_1e = 0;
      do {
        if (((*(char *)((int)plVar18 + 0x31) != '\0') ||
            ((*(long *)((int)plVar18 + 0x3a) - local_16 < 1 && (*(int *)((int)plVar18 + 0x1e) != 0))
            )) || (*(char *)((int)plVar18 + 0x2e) != '\0')) {
          if (*(char *)((int)plVar18 + 0x31) != '\0') {
            *(long *)((int)plVar18 + 0x3a) = local_16;
            *(undefined1 *)((int)plVar18 + 0x31) = 0;
          }
          local_12 = 0;
          pcVar17 = (char *)*(undefined2 *)((int)plVar18 + 0x22);
          pcVar13 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
          // String constant reference
          pcVar14 = (char *)s_engine_rf_1150_157c + 4;
          // String constant reference
          FUN_1120_0fd1();
          while ((*(uint *)(pcVar17 + 0x1c) < *(uint *)(pcVar17 + 0x1e) &&
                 ((char)((uint)pcVar14 >> 8) == '\0'))) {
            uVar16 = 0;
            if ((pcVar17[0x2f] == '\0') && (*(int *)(pcVar17 + 0x1c) != 0)) {
              pcVar17 = (char *)((ulong)(uint)(*(int *)(pcVar17 + 0x1e) - *(int *)(pcVar17 + 0x1c))
                                 * 0xd >> 0x10);
              uVar16 = (undefined1)((uint)**(undefined2 **)(pcVar17 + 0x20) >> 8);
              piVar4 = *(int **)(pcVar17 + 0x20);
              local_12 = CONCAT22(((int *)piVar4)[1],*piVar4 + *(int *)(pcVar17 + 0x1c) * 0xd);
              local_16 = CONCAT22(pcVar13,0x15e4);
              FUN_1120_103c();
              *(int *)(pcVar17 + 0x1e) = *(int *)(pcVar17 + 0x1e) - *(int *)(pcVar17 + 0x1c);
              (pcVar17 + 0x1c)[0] = '\0';
              (pcVar17 + 0x1c)[1] = '\0';
            }
            if (**(long **)(pcVar17 + 0x20) == 0) {
              uVar16 = 0x16;
              FUN_1050_1ac5();
              pcVar17 = unaff_SS;
            }
            piVar4 = *(int **)(pcVar17 + 0x20);
            iVar1 = ((int *)piVar4)[1];
            puVar11 = (undefined1 *)(*piVar4 + *(int *)(pcVar17 + 0x1c) * 0xd);
            uVar12 = ZEXT24(puVar11);
            pcVar14 = (char *)CONCAT11(uVar16,1);
            pcVar13 = (char *)0x1020;
            switch(*(undefined1 *)CONCAT22(iVar1,puVar11)) {
            case 1:
              pcVar17 = *(char **)(puVar11 + 1);
              pcVar14 = (char *)0x1020;
              local_12 = CONCAT22(0x1665,(undefined2)local_12);
              FUN_1020_07bc();
              break;
            case 2:
              pcVar14 = (char *)((ulong)*(undefined4 *)(puVar11 + 1) >> 0x10);
              local_12 = 0x10201689;
              FUN_1020_08ae();
              pcVar17 = pcVar14;
              break;
            case 3:
              if (*(long *)(puVar11 + 1) < 0) {
                lVar9 = -*(long *)(puVar11 + 1) * *(long *)(pcVar17 + 0x36);
              }
              else {
                lVar9 = *(long *)(puVar11 + 1);
              }
              local_12 = local_12 + lVar9;
              if ((*(int *)(pcVar17 + 0x32) == 1) &&
                 (local_12 < local_16 - *(long *)(pcVar17 + 0x3a))) {
                iVar1 = 0;
                *(long *)(pcVar17 + 0x3a) = local_12 + *(long *)(pcVar17 + 0x3a);
                local_12 = 0;
              }
              else {
                iVar1 = 1;
              }
              pcVar14 = (char *)(iVar1 << 8);
              break;
            case 4:
              uVar6 = FUN_1110_18e5();
              uVar15 = (undefined2)uVar12;
              iVar7 = (int)(char)puVar11[0xb];
              iVar1 = *(int *)(puVar11 + 9);
              pcVar14 = (char *)*(undefined2 *)(iVar1 + 7);
              local_12 = CONCAT22(*(undefined2 *)(iVar1 + 5),*(undefined2 *)(iVar1 + 1));
              local_16 = 0x111016ed;
              FUN_10e0_2bdf();
              pcVar13 = (char *)s_NewAnimation_1_1150_1109 + 7;
              // String constant reference
              uVar8 = FUN_1110_18e5();
              local_1e = local_1e + (((ulong)uVar8 | uVar12 << 0x10) - CONCAT22(uVar15,uVar6));
              pcVar17 = (char *)0x10e0;
              break;
            case 5:
              (pcVar17 + 0x1c)[0] = -1;
              (pcVar17 + 0x1c)[1] = -1;
              break;
            case 6:
              pcVar14 = (char *)((ulong)*(undefined4 *)(puVar11 + 1) >> 0x10);
              local_12 = 0x102016ad;
              FUN_1020_08e4();
              pcVar13 = (char *)0x1020;
              pcVar17 = pcVar14;
              break;
            case 7:
              uVar3 = *(undefined4 *)(pcVar17 + 0x18);
              pcVar14 = (char *)0x1020;
              local_12 = CONCAT22(0x17a8,(undefined2)local_12);
              FUN_10f0_5f6a();
              pcVar13 = (char *)s_No_room_for_animation_record_1150_10ec + 4;
              // String constant reference
              pcVar17 = (char *)((ulong)uVar3 >> 0x10);
              break;
            case 8:
              pcVar17 = *(char **)(puVar11 + 1);
              FUN_1018_1c51();
              pcVar13 = (char *)0x1018;
              break;
            default:
              local_12 = CONCAT22((char *)s_thing_>what_is_bad__1150_1166,0x1020);
              // String constant reference
              local_16 = CONCAT22(0x1822,(undefined2)local_16);
              FUN_1050_19ba();
              pcVar13 = (char *)0x1050;
              pcVar14 = unaff_SS;
              pcVar17 = (char *)0x0;
              break;
            case 10:
              *(undefined4 *)0x5700 = (char *)CONCAT22(uVar5,pcVar17);
              *(undefined1 *)0x5704 = 0;
              local_12 = CONCAT22(*(undefined2 *)(*(int *)(puVar11 + 7) + 9),0x1020);
              local_16 = CONCAT22(0x17ef,(undefined2)local_16);
              FUN_1038_0066();
              *(undefined4 *)0x5700 = 0;
              pcVar14 = (char *)0x100;
              pcVar13 = (char *)0x1038;
              pcVar17 = unaff_SS;
              break;
            case 0xb:
              *(undefined4 *)(pcVar17 + 0x36) = *(undefined4 *)(puVar11 + 1);
              pcVar13 = (char *)0x1020;
            }
            if (*(char *)0x5704 == '\0') {
              *(int *)(pcVar17 + 0x1c) = *(int *)(pcVar17 + 0x1c) + 1;
            }
            else {
              *(undefined1 *)0x5704 = 0;
            }
          }
          plVar18 = *(long **)(pcVar17 + 0x22);
          uVar15 = 0x1862;
          FUN_1120_0fe6();
          if ((int)plVar18[7] == *(int *)((int)plVar18 + 0x1e)) {
            if (plVar18[8] != 0) {
              FUN_1120_0fe6();
              plVar18 = (long *)0x0;
              uVar15 = *(undefined2 *)0x20;
              local_12 = 0x112018a6;
              FUN_10a8_03b1();
            }
            *(undefined2 *)((int)plVar18 + 0x1e) = 0;
            *(undefined2 *)(plVar18 + 7) = 0;
          }
          *(long *)((int)plVar18 + 0x3a) = local_12 + *(long *)((int)plVar18 + 0x3a);
        }
        uVar16 = (undefined1)uVar15;
        plVar2 = *(long **)CONCAT22(uVar5,plVar18);
        plVar18 = (long *)plVar2;
        uVar5 = (undefined2)((ulong)plVar2 >> 0x10);
      } while (plVar2 != (long *)*(long *)0x5648);
      if (1 < local_1e) {
        plVar18 = (long *)(long *)*(undefined4 *)0x5648;
        uVar15 = (undefined2)((ulong)*(undefined4 *)0x5648 >> 0x10);
        do {
          if ((*(int *)((int)plVar18 + 0x32) == 1) &&
             (0 < *(long *)((int)plVar18 + 0x3a) - local_16)) {
            *(long *)((int)plVar18 + 0x3a) = *(long *)((int)plVar18 + 0x3a) + local_1e;
          }
          plVar2 = *(long **)CONCAT22(uVar15,plVar18);
          plVar18 = (long *)plVar2;
          uVar15 = (undefined2)((ulong)plVar2 >> 0x10);
        } while (plVar2 != (long *)*(long *)0x5648);
      }
    }
    FUN_1020_0eb7();
    uVar10 = extraout_AH_00;
    if (param_1 == 0) {
      FUN_1020_211d();
      uVar10 = extraout_AH_01;
    }
    return CONCAT11(uVar10,uVar16);
  }
  return (uint)extraout_AH << 8;
}



