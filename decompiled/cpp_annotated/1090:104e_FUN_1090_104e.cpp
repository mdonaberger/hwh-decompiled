//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1090:104e_FUN_1090_104e.c
// Function: 1090:104e_FUN_1090_104e
// Address: 1090:104e
// Segment: 1090 - Code segment - Additional application functions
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

/* Function: FUN_1090_104e at 1090:104e */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1090_104e(int *param_1,int *param_2,int *param_3,undefined4 param_4,int *param_5,char *param_6,
             undefined2 param_7,int *param_8,int *param_9,int *param_10,char param_11,
             undefined2 *param_12)

{
  uint *puVar1;
  int **ppiVar2;
  int *piVar3;
  int **ppiVar4;
  int *piVar5;
  int *piVar6;
  undefined2 *puVar7;
  char cVar8;
  int *piVar9;
  int *piVar10;
  ulong uVar11;
  uint uVar12;
  int *piVar13;
  char *pcVar14;
  int *piVar15;
  undefined4 *puVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int *in_EDX;
  // Register variable - x86 register passed by caller
  uint unaff_SI;
  // Register variable - x86 register passed by caller
  int **ppiVar20;
  int unaff_DI;
  // Register variable - x86 register passed by caller
  int **ppiVar21;
  int *piVar22;
  undefined2 uVar23;
  undefined2 uVar24;
  uint unaff_SS;
  // Register variable - x86 register passed by caller
  int local_96 [17];
  int *local_74 [5];
  int *local_60;
  long local_5c;
  int *local_58;
  int *local_54;
  long local_50;
  undefined4 local_4c;
  undefined4 local_48;
  undefined4 local_44;
  undefined4 local_40;
  int *local_3c;
  int *piStack_3a;
  undefined4 local_38;
  int local_34;
  int *local_32;
  int local_30;
  char *pcStack_2e;
  undefined4 local_2c;
  undefined4 local_28;
  char *local_24;
  int *piStack_22;
  int *local_20;
  undefined2 uStack_1e;
  int *local_1c;
  int *local_14;
  int *piStack_12;
  int *piStack_10;
  int **local_c;
  
  FUN_1000_41cb();
  local_c = (int **)&local_c;
  piStack_12 = (int *)param_10;
  piVar22 = piStack_12;
  piStack_10 = (int *)((ulong)param_10 >> 0x10);
  local_14 = param_9;
  local_28 = (int *)CONCAT22(0x1087,(int *)local_28);
  FUN_1090_0860();
  if (param_12 == (undefined2 *)0x0) {
    uVar12 = unaff_SS;
    if (param_11 != '\0') {
      uVar12 = unaff_SI;
    }
    local_54 = (int *)(long)(int)(uVar12 + *param_3);
    local_5c = (long)local_54 - (long)(int)unaff_SI;
    in_EDX = (int *)((long)local_54 - (long)(int)unaff_SS);
    local_58 = in_EDX;
    local_50 = (long)unaff_DI + (long)local_54;
  }
  else {
    local_c = &local_60;
    piStack_10 = (undefined2 *)param_12;
    piStack_12 = (int *)0x1000;
    local_14 = (int *)0x10a4;
    FUN_1000_480f();
  }
  piVar15 = (int *)0x1000;
  iVar19 = *(int *)((int)param_4 + 0x2e);
  piVar13 = (int *)param_3;
  uVar23 = (undefined2)((ulong)param_3 >> 0x10);
  if (iVar19 == -1) {
    local_60 = (int *)(long)(piVar13[3] - (int)local_c);
  }
  else if (iVar19 == 0) {
    local_60 = (int *)(long)piVar13[1];
  }
  else if (iVar19 == 1) {
    iVar19 = (piVar13[1] + piVar13[3]) - (int)local_c;
    in_EDX = (int *)(ulong)(uint)(iVar19 >> 0xf);
    local_60 = (int *)(long)(iVar19 / 2);
  }
  piVar13 = (int *)in_EDX;
  if (*(int *)CONCAT22(param_2,param_1) == 1) {
    if (local_50 < param_1[0x1b]) {
      (param_1 + 0x1d)[0] = -1;
      (param_1 + 0x1d)[1] = -1;
    }
    else if ((param_1[0x1b] < *param_3) || ((long)param_1[0x1c] < (long)local_60)) {
      (param_1 + 0x1d)[0] = 0;
      (param_1 + 0x1d)[1] = 0;
      *(undefined1 *)(param_1 + 0x1f) = 0;
    }
    else {
      if ((0 < (long)param_10) && (*(char *)((int)piVar22 + (int)param_8._2_2_ + -1) == '\r')) {
        param_10 = (int *)((long)param_10 + -1);
      }
      local_c = (int **)((ulong)param_10 >> 0x10);
      piStack_10 = param_9;
      piStack_12 = param_8._2_2_;
      local_14 = (int *)param_8;
      iVar19 = FUN_1090_0ea9();
      param_1[0x1e] = (int)piVar13;
      param_1[0x1d] = iVar19;
      *(bool *)(param_1 + 0x1f) = *(int **)(param_1 + 0x1d) == param_10;
    }
  }
  else {
    piVar9 = *(int **)(param_1 + 1);
    piVar10 = *(int **)(param_1 + 3);
    local_c = (int **)(param_1 + 7);
    piStack_10 = (int *)((char *)s_rotateCursor_1150_1238 + 2);
    // String constant reference
    FUN_1090_101b();
    if ((*(int *)CONCAT22(param_2,param_1) == 0) && (piVar9 == (int *)0x0)) {
      ppiVar20 = &local_60;
      piVar22 = param_1 + 7;
      for (iVar19 = 10; iVar19 != 0; iVar19 = iVar19 + -1) {
        piVar3 = piVar22;
        piVar22 = piVar22 + 1;
        ppiVar2 = ppiVar20;
        ppiVar20 = (int **)((int)ppiVar20 + 2);
        *piVar3 = *(int *)ppiVar2;
      }
    }
    piVar3 = (int *)CONCAT22(param_5,param_4._2_2_);
    if ((*(int *)CONCAT22(param_2,param_1) != 0) ||
       (piVar3 = (int *)CONCAT22(param_5,param_4._2_2_), piVar10 != (int *)0x0)) {
      do {
        if (((int *)CONCAT22(param_6,param_5) == (int *)0xffffffff) ||
           ((long)param_10 < (long)CONCAT22(param_6,param_5))) {
          param_5 = (int *)param_10;
          param_6 = (char *)((ulong)param_10 >> 0x10);
        }
        piVar5 = (int *)CONCAT22(param_6,param_5);
        uVar23 = (undefined2)((ulong)param_4 >> 0x10);
        iVar19 = (int)param_4;
        if (*(int *)(iVar19 + 0x10) == 1) {
          local_c = (int **)&local_34;
          piStack_10 = (int *)param_3;
          local_14 = (int *)((char *)s_bad_region_1150_12c0 + 2);
          // String constant reference
          piStack_12 = piVar15;
          FUN_1000_480f();
          piVar22 = (int *)in_EDX;
          local_24 = (char *)*(undefined4 *)(iVar19 + 0x44);
          local_28 = (int *)*(undefined4 *)(iVar19 + 0x48);
          local_2c = (int *)*(long *)(iVar19 + 0x4c);
          if ((local_24 == (char *)0x0) || (*local_24 == '\0')) {
            local_c = (int **)*(undefined2 *)(iVar19 + 0x3c);
            piStack_10 = (int *)((char *)s_ScanRgnRects_1150_1304 + 4);
            // String constant reference
            piVar13 = (int *)FUN_1070_09d6();
            local_28 = (int *)CONCAT22(piVar22,piVar13);
            local_c = (int **)*(undefined2 *)(iVar19 + 0x3c);
            piStack_10 = (int *)0x1321;
            piVar13 = (int *)FUN_1070_099e();
            local_38 = (int *)CONCAT22(piVar22,piVar13);
            local_c = (int **)0x1070;
            pcVar14 = (char *)FUN_1000_41b4();
            local_24 = (char *)CONCAT22(piVar22,pcVar14);
            local_c = (int **)0x1000;
            piVar13 = piVar22;
            piVar15 = (int *)FUN_1000_41b4();
            _local_3c = (int *)CONCAT22(piVar13,piVar15);
            local_c = (int **)0x1000;
            puVar16 = (undefined4 *)FUN_1000_41b4();
            local_40 = (undefined4 *)CONCAT22(piVar13,puVar16);
            local_44 = *(long *)(iVar19 + 0xc);
            while( true ) {
              if ((local_44 == 0) || (*(int *)((int)local_44 + 0x10) != 1)) break;
              local_44 = *(long *)((int)local_44 + 0xc);
            }
            if (local_44 == 0) {
              local_96[0] = 0;
              local_96[1] = 0;
              local_96[2] = 0;
              local_96[3] = 0xffff;
              local_96[4] = 0xffff;
              local_96[5] = 0xffff;
              local_96[6] = 0;
              local_96[7] = 9;
              local_96[8] = 0;
              local_96[9] = 0;
              local_96[10] = 0;
              local_96[0xb] = 0;
              local_96[0xe] = 0xffff;
              local_96[0x10] = 1;
              local_96[0xd] = 0xffff;
              local_96[0xf] = 1;
              local_96[0xc] = 0;
            }
            else {
              local_c = (int **)local_96;
              piStack_10 = (int *)((int)local_44 + 0x1a);
              piStack_12 = (int *)0x1000;
              local_14 = (int *)((char *)s_DisposeGamePopup_1150_13bf + 10);
              // String constant reference
              FUN_1000_480f();
            }
            local_96[0xc] = local_96[0xc] & 0xfeff;
            local_c = (int **)local_38;
            piStack_10 = (int *)(undefined4 *)local_40;
            piStack_12 = piStack_3a;
            local_14 = local_3c;
            in_EDX = (int *)(ulong)unaff_SS;
            FUN_1000_4831();
            FUN_1070_0a0e();
            local_48 = 0;
            local_4c = 0;
            piVar13 = (int *)_local_3c;
            if (local_38 == (int *)0x0) {
              local_38 = (int *)0x1;
              piVar15 = local_96;
              for (iVar19 = 0x11; iVar19 != 0; iVar19 = iVar19 + -1) {
                piVar10 = piVar13;
                piVar13 = piVar13 + 1;
                piVar9 = piVar15;
                piVar15 = piVar15 + 1;
                *piVar10 = *piVar9;
              }
              *local_40 = local_28;
            }
            param_1 = (int *)((ulong)local_38 >> 0x10);
            piVar13 = (int *)FUN_1030_0a34();
            local_2c = (int *)CONCAT22((int *)in_EDX,piVar13);
            param_4 = CONCAT22(pcVar14,pcVar14);
            param_3 = (int *)CONCAT22(pcVar14,(int *)0x1030);
            param_2 = (int *)((char *)s_ConfigureGPortModule_1150_14e1 + 9);
            // String constant reference
            FUN_1030_1e95();
            FUN_1000_40be();
            param_8._2_2_ = (int *)((ulong)local_40 >> 0x10);
            param_6 = (char *)s_Chicago_1150_1504 + 2;
            // String constant reference
            FUN_1000_40be();
            param_5 = piVar22;
          }
          piVar15 = (int *)0x1000;
          uVar23 = (undefined2)((ulong)param_4 >> 0x10);
          if ((*(byte *)((int)param_4 + 0x33) & 1) != 0) {
            for (local_38 = local_2c; local_38 != (int *)0x0;
                local_38 = *(int **)((int *)local_38 + 4)) {
              uVar24 = (undefined2)((ulong)local_38 >> 0x10);
              puVar1 = (uint *)((int *)local_38 + 0x19);
              *puVar1 = *puVar1 ^ 0x100;
            }
          }
          local_32 = (int *)local_60;
          ppiVar20 = &local_60;
          ppiVar21 = local_74;
          for (iVar19 = 10; iVar19 != 0; iVar19 = iVar19 + -1) {
            ppiVar4 = ppiVar21;
            ppiVar21 = (int **)((int)ppiVar21 + 2);
            ppiVar2 = ppiVar20;
            ppiVar20 = (int **)((int)ppiVar20 + 2);
            *(undefined2 *)ppiVar4 = *(undefined2 *)ppiVar2;
          }
          *(int **)(param_1 + 1) = local_28;
          *(int **)(param_1 + 3) = local_28;
          local_c = local_74;
          piStack_12 = (int *)local_28;
          piStack_10 = (int *)((ulong)local_28 >> 0x10);
          local_14 = piStack_22;
          piVar13 = (int *)local_2c + 0x28;
          piVar22 = local_2c._2_2_;
          uStack_1e = (undefined2)*(undefined4 *)((int *)local_2c + 0x20);
          local_1c = (int *)((ulong)*(undefined4 *)((int *)local_2c + 0x20) >> 0x10);
          piVar3 = (int *)CONCAT22(uStack_1e,local_2c._2_2_);
          local_28 = (int *)CONCAT22(&local_34,param_2);
          local_2c = (int *)CONCAT22(param_1,(int *)0x1000);
          pcStack_2e = (char *)s_UseResFile_emulation_passed_refN_1150_1586 + 0x1f;
          // String constant reference
          FUN_1090_104e();
          local_60 = local_74[0];
          param_10 = (int *)((long)param_10 - (long)CONCAT22(param_6,param_5));
          piVar9 = (int *)((long)CONCAT22((char *)local_24,piVar22) -
                          (long)CONCAT22(param_6,param_5));
          piVar10 = (int *)(CONCAT22(piVar13,local_1c) - (long)CONCAT22(param_6,param_5));
          param_8 = (int *)((ulong)(uint)((int)param_8._2_2_ + (int)param_5) << 0x10);
          if ((*(byte *)((int)param_4 + 0x33) & 1) != 0) {
            for (local_38 = local_2c; local_38 != (int *)0x0;
                local_38 = *(int **)((int *)local_38 + 4)) {
              uVar23 = (undefined2)((ulong)local_38 >> 0x10);
              puVar1 = (uint *)((int *)local_38 + 0x19);
              *puVar1 = *puVar1 ^ 0x100;
            }
          }
          if (*(int *)CONCAT22(param_2,param_1) == 0) {
            if (piVar9 == (int *)0x0) {
              ppiVar20 = &local_60;
              piVar22 = param_1 + 7;
              for (iVar19 = 10; iVar19 != 0; iVar19 = iVar19 + -1) {
                piVar5 = piVar22;
                piVar22 = piVar22 + 1;
                ppiVar2 = ppiVar20;
                ppiVar20 = (int **)((int)ppiVar20 + 2);
                *piVar5 = *(int *)ppiVar2;
              }
            }
            if (piVar10 == (int *)0x0) {
LAB_1090_17d7:
              ppiVar20 = &local_60;
              param_1 = param_1 + 0x11;
              for (iVar19 = 10; iVar19 != 0; iVar19 = iVar19 + -1) {
                piVar9 = param_1;
                param_1 = param_1 + 1;
                ppiVar2 = ppiVar20;
                ppiVar20 = (int **)((int)ppiVar20 + 2);
                *piVar9 = *(int *)ppiVar2;
              }
              goto LAB_1090_1831;
            }
          }
        }
        else {
          while( true ) {
            param_5 = (int *)piVar5;
            local_1c = (int *)piVar10;
            if ((long)piVar5 < 1) break;
            if (*(int *)CONCAT22(param_2,param_1) == 2) {
              cVar8 = *(char *)((int)param_5 + (int)param_8._2_2_ + -1);
              if (((*(byte *)(iVar19 + 0x33) & 1) != 0) && ((*(byte *)(iVar19 + 0x32) & 0x10) == 0))
              {
                local_2c = (int *)CONCAT22((int *)local_58,(int *)local_2c);
                local_28 = (int *)CONCAT22((undefined2)local_50,(int *)local_60);
                local_c = (int **)((int)&local_2c + 2);
                piVar15 = (int *)0x1098;
                piStack_10 = (int *)0x16a0;
                FUN_1098_1a6e();
              }
              local_c = (int **)param_9;
              piStack_12 = (int *)(iVar19 + 0x1a);
              local_14 = (int *)local_54;
              piVar9 = (int *)CONCAT22((int *)local_60,piVar15);
              piVar10 = (int *)CONCAT22(0x16c0,local_1c);
              piStack_10 = (int *)uVar23;
              iVar17 = FUN_1090_0767();
              local_60 = (int *)(long)iVar17;
              piVar3 = piVar5;
              if (((*(byte *)(iVar19 + 0x33) & 1) != 0) && ((*(byte *)(iVar19 + 0x32) & 0x10) == 0))
              {
                if (cVar8 == '\r') {
                  iVar18 = 8;
                }
                else {
                  iVar18 = 0;
                }
                local_2c = (int *)CONCAT22((int *)local_58,(int *)local_2c);
                local_28 = (int *)CONCAT22((undefined2)local_50,(int *)(iVar18 + iVar17));
                local_c = (int **)&local_30;
                piStack_10 = (int *)(iVar19 + 0x20);
                local_14 = (int *)0x171d;
                piStack_12 = piVar15;
                FUN_1000_480f();
                local_c = (int **)&local_30;
                piStack_10 = (int *)((int)&local_2c + 2);
                piStack_12 = (int *)0x1000;
                piVar15 = (int *)0x1098;
                local_14 = (int *)0x172c;
                FUN_1098_1a01();
              }
            }
            else if (*(int *)CONCAT22(param_2,param_1) == 0) {
              if (((((long)piVar9 < 1) || (piVar3 = piVar9, (long)piVar5 <= (long)piVar9)) &&
                  (piVar3 = piVar5, 0 < (long)piVar10)) && ((long)piVar10 < (long)piVar5)) {
                piVar3 = piVar10;
              }
              local_20 = (int *)piVar3;
              local_c = &local_14;
              piStack_10 = local_20;
              piStack_12 = param_9;
              local_14 = param_8._2_2_;
              FUN_1090_0622();
              local_60 = (int *)((long)local_60 + (long)(int)local_14);
              piVar9 = (int *)(CONCAT22(uVar23,iVar19 + 0x1a) - (long)piVar3);
              piVar10 = (int *)(CONCAT22(piVar15,0x1798) - (long)piVar3);
              if (piVar9 == (int *)0x0) {
                ppiVar20 = &local_60;
                piVar22 = param_1 + 7;
                for (iVar17 = 10; iVar17 != 0; iVar17 = iVar17 + -1) {
                  piVar6 = piVar22;
                  piVar22 = piVar22 + 1;
                  ppiVar2 = ppiVar20;
                  ppiVar20 = (int **)((int)ppiVar20 + 2);
                  *piVar6 = *(int *)ppiVar2;
                }
              }
              if (piVar10 == (int *)0x0) goto LAB_1090_17d7;
            }
            local_20 = (int *)piVar3;
            piVar5 = (int *)((long)piVar5 - (long)piVar3);
            param_10 = (int *)((long)param_10 - (long)piVar3);
            param_8 = (int *)((ulong)(uint)((int)param_8._2_2_ + (int)local_20) << 0x10);
          }
        }
        if ((long)param_10 < 1) goto LAB_1090_1831;
        param_4 = *(undefined4 *)((int)param_4 + 8);
        piVar5 = (int *)*(undefined4 *)((int)param_4 + 0x40);
        param_5 = (int *)piVar5;
        param_6 = (char *)((ulong)piVar5 >> 0x10);
      } while( true );
    }
    ppiVar20 = &local_60;
    param_1 = param_1 + 0x11;
    for (iVar19 = 10; iVar19 != 0; iVar19 = iVar19 + -1) {
      piVar9 = param_1;
      param_1 = param_1 + 1;
      ppiVar2 = ppiVar20;
      ppiVar20 = (int **)((int)ppiVar20 + 2);
      *piVar9 = *(int *)ppiVar2;
    }
  }
LAB_1090_1831:
  if (param_12 != (undefined2 *)0x0) {
    ppiVar20 = &local_60;
    uVar11 = (ulong)param_12 >> 0x10;
    for (iVar19 = 10; iVar19 != 0; iVar19 = iVar19 + -1) {
      puVar7 = (undefined2 *)param_12;
      param_12._0_2_ = (undefined2 *)param_12 + 1;
      ppiVar2 = ppiVar20;
      ppiVar20 = (int **)((int)ppiVar20 + 2);
      *puVar7 = *(undefined2 *)ppiVar2;
    }
  }
  return;
}



