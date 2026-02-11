//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1f81_FUN_1000_1f81.c
// Function: 1000:1f81_FUN_1000_1f81
// Address: 1000:1f81
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Window enable/disable - Controls window enabled state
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

/* Function: FUN_1000_1f81 at 1000:1f81 */

/* WARNING (jumptable): Unable to track spacebase fully for stack */

undefined2 __cdecl16near  // Near call - same segment (16-bit) FUN_1000_1f81(void)

{
  byte *pbVar1;
  char *pcVar2;
  undefined2 *puVar3;
  char cVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  uint uVar8;
  undefined2 uVar9;
  byte bVar10;
  uint uVar11;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  byte *pbVar12;
  byte *pbVar13;
  undefined2 *puVar14;
  byte *pbVar15;
  char *pcVar16;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  bool bVar17;
  char cVar18;
  undefined4 uVar19;
  
LAB_1000_1f83:
  pbVar13 = (byte *)*(undefined2 *)(unaff_BP + 0xc);
LAB_1000_1f86:
  pbVar1 = pbVar13;
  pbVar13 = pbVar13 + 1;
  bVar10 = *pbVar1;
  if (bVar10 == 0) goto switchD_1000_2029_caseD_0;
  if (bVar10 != 0x25) goto LAB_1000_1f93;
  *(undefined2 *)(unaff_BP + -10) = 0xffff;
  pcVar16 = (char *)*(undefined2 *)(unaff_BP + 0xe);
  *(undefined1 *)(unaff_BP + -1) = 0x20;
  pbVar15 = pbVar13;
LAB_1000_200e:
  pbVar13 = pbVar15 + 1;
  bVar10 = *pbVar15;
  pcVar7 = (char *)(int)(char)bVar10;
  *(int *)(unaff_BP + 0xc) = (int)pbVar13;
  if ((int)pcVar7 < 0) goto switchD_1000_2029_caseD_0;
  switch(pcVar7[0x4670]) {
  case '\0':
  case '\x01':
  case '\x02':
    goto switchD_1000_2029_caseD_0;
  case '\x03':
    goto switchD_1000_2029_caseD_3;
  case '\x04':
    *(byte *)(unaff_BP + -1) = *(byte *)(unaff_BP + -1) | 1;
    pbVar15 = pbVar13;
    goto LAB_1000_200e;
  case '\x05':
    LOCK();
    iVar5 = *(int *)(unaff_BP + -10);
    *(int *)(unaff_BP + -10) = (int)(pcVar7 + -0x30);
    UNLOCK();
    pbVar15 = pbVar13;
    if (-1 < iVar5) {
      *(int *)(unaff_BP + -10) = *(int *)(unaff_BP + -10) + iVar5 * 10;
    }
    goto LAB_1000_200e;
  case '\x06':
    goto switchD_1000_2029_caseD_6;
  case '\a':
  case '\b':
    uVar9 = 10;
    break;
  case '\t':
    uVar9 = 0;
    break;
  case '\n':
    thunk_FUN_1000_042c(*(undefined2 *)(unaff_BP + 4),*(undefined2 *)(unaff_BP + 6),
    // Register variable - x86 register passed by caller
                        *(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10),
                        // Register variable - x86 register passed by caller
                        *(uint *)(unaff_BP + -10) & 0x7fff,unaff_BP + -6);
                        // Register variable - x86 register passed by caller
    cVar18 = '\0';
    cVar4 = *(int *)(unaff_BP + -8) < 0;
    if (*(int *)(unaff_BP + -8) < 1) {
    // Register variable - x86 register passed by caller
      thunk_FUN_1000_0747();
      if (cVar18 != cVar4) goto switchD_1000_2029_default;
      goto switchD_1000_2029_caseD_0;
    }
    if ((*(byte *)(unaff_BP + -1) & 1) == 0) {
      FUN_1000_1f66();
      *(int *)(unaff_BP + -4) = *(int *)(unaff_BP + -4) + 1;
      if ((*(byte *)(unaff_BP + -1) & 4) == 0) {
        if ((*(byte *)(unaff_BP + -1) & 8) == 0) {
          uVar9 = 0;
        }
        else {
          uVar9 = 8;
        }
      }
      else {
        uVar9 = 4;
      }
      if ((*(byte *)(unaff_BP + -1) & 0x20) == 0) {
        pcVar16 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
      }
      thunk_FUN_1000_074f(pcVar7,pcVar16,uVar9);
    }
    else {
      thunk_FUN_1000_0747();
    }
    goto LAB_1000_1f83;
  case '\v':
    *(byte *)(unaff_BP + -1) = *(byte *)(unaff_BP + -1) | 8;
    pbVar15 = pbVar13;
    goto LAB_1000_200e;
  case '\f':
    *(byte *)(unaff_BP + -1) = *(byte *)(unaff_BP + -1) | 2;
    pbVar15 = pbVar13;
    goto LAB_1000_200e;
  case '\r':
    *(byte *)(unaff_BP + -1) = *(byte *)(unaff_BP + -1) | 4;
    pbVar15 = pbVar13;
    goto LAB_1000_200e;
  case '\x0e':
    uVar9 = 8;
    break;
  case '\x0f':
    pcVar16 = (char *)s_qwaveNext_p____d_1150_21cc + 8;
    // String constant reference
    goto LAB_1000_2392;
  case '\x10':
    puVar14 = (undefined2 *)(unaff_BP + -0x2a);
    for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar3 = puVar14;
      puVar14 = puVar14 + 1;
      *puVar3 = 0;
    }
    pbVar12 = pbVar15 + 2;
    bVar10 = *pbVar13;
    *(byte *)(unaff_BP + -1) = *(byte *)(unaff_BP + -1) & 0xef;
    if (bVar10 == 0x5e) {
      *(byte *)(unaff_BP + -1) = *(byte *)(unaff_BP + -1) | 0x10;
      pbVar1 = pbVar12;
      pbVar12 = pbVar15 + 3;
      bVar10 = *pbVar1;
    }
    uVar8 = (uint)bVar10;
LAB_1000_229a:
    pbVar13 = pbVar12;
    pbVar15 = (byte *)(uVar8 >> 3);
    bVar10 = '\x01' << ((byte)uVar8 & 7);
    iVar5 = (uint)bVar10 << 8;
    pbVar15[unaff_BP + -0x2a] = pbVar15[unaff_BP + -0x2a] | bVar10;
    uVar11 = uVar8;
    while( true ) {
      pbVar12 = pbVar13 + 1;
      bVar10 = *pbVar13;
      uVar8 = (uint)bVar10;
      if (bVar10 == 0) goto switchD_1000_2029_caseD_0;
      if (bVar10 == 0x5d) break;
      if (((bVar10 != 0x2d) || (bVar10 = (byte)uVar11, *pbVar12 < bVar10)) || (*pbVar12 == 0x5d))
      goto LAB_1000_229a;
      pbVar13 = pbVar13 + 2;
      cVar4 = *pbVar12 - bVar10;
      if (cVar4 != '\0') {
        uVar11 = (uint)(byte)(bVar10 + cVar4);
        do {
          bVar17 = iVar5 < 0;
          bVar10 = (char)((uint)iVar5 >> 8) << 1 | bVar17;
          iVar5 = (uint)bVar10 << 8;
          pbVar15 = pbVar15 + bVar17;
          pbVar15[unaff_BP + -0x2a] = pbVar15[unaff_BP + -0x2a] | bVar10;
          cVar4 = cVar4 + -1;
        } while (cVar4 != '\0');
      }
    }
    *(int *)(unaff_BP + 0xc) = (int)pbVar12;
    *(uint *)(unaff_BP + -10) = *(uint *)(unaff_BP + -10) & 0x7fff;
    iVar5 = *(int *)(unaff_BP + -10);
    if ((*(byte *)(unaff_BP + -1) & 1) == 0) {
      FUN_1000_1f66();
    }
    while (iVar6 = iVar5 + -1, 0 < iVar5) {
      *(int *)(unaff_BP + -6) = *(int *)(unaff_BP + -6) + 1;
      uVar8 = (*(code *)*(undefined2 *)(unaff_BP + 4))
                        (*(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10));
                        // Register variable - x86 register passed by caller
      if ((int)uVar8 < 0) {
        if ((iVar5 < *(int *)(unaff_BP + -10)) && ((*(byte *)(unaff_BP + -1) & 1) == 0)) {
          *pbVar15 = 0;
          *(int *)(unaff_BP + -4) = *(int *)(unaff_BP + -4) + 1;
        }
        goto switchD_1000_2029_default;
      }
      if ((*(byte *)(unaff_BP + (uVar8 >> 3) + -0x2a) & '\x01' << ((byte)uVar8 & 7)) == 0) {
        if ((*(byte *)(unaff_BP + -1) & 0x10) == 0) goto LAB_1000_2336;
      }
      else if ((*(byte *)(unaff_BP + -1) & 0x10) != 0) {
LAB_1000_2336:
        (*(code *)*(undefined2 *)(unaff_BP + 6))
        // Register variable - x86 register passed by caller
                  (uVar8,*(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10));
                  // Register variable - x86 register passed by caller
        *(int *)(unaff_BP + -6) = *(int *)(unaff_BP + -6) + -1;
        if (iVar5 < *(int *)(unaff_BP + -10)) break;
        // Register variable - x86 register passed by caller
        goto LAB_1000_2357;
      }
      iVar5 = iVar6;
      if ((*(byte *)(unaff_BP + -1) & 1) == 0) {
        pbVar1 = pbVar15;
        pbVar15 = pbVar15 + 1;
        *pbVar1 = (byte)uVar8;
      }
    }
    if ((*(byte *)(unaff_BP + -1) & 1) == 0) {
      *(int *)(unaff_BP + -4) = *(int *)(unaff_BP + -4) + 1;
LAB_1000_2357:
      if ((*(byte *)(unaff_BP + -1) & 1) == 0) {
        *pbVar15 = 0;
      }
    }
    goto LAB_1000_1f83;
  case '\x11':
    goto switchD_1000_2029_caseD_11;
  case '\x12':
    uVar9 = 0x10;
    break;
  case '\x13':
    pcVar16 = (char *)s_callback_deleted__op____d__chan___1150_20d7 + 0x11;
    // String constant reference
    goto LAB_1000_2392;
  case '\x14':
    *(byte *)(unaff_BP + -1) = *(byte *)(unaff_BP + -1) & 0xdf;
    pbVar15 = pbVar13;
    goto LAB_1000_200e;
  case '\x15':
    goto switchD_1000_2029_caseD_15;
  default:
    goto switchD_1000_2029_default;
  }
  if ((((uint)pcVar7 & 0x20) == 0) &&
     (pcVar7 != (char *)s_Borland_C_____Copyright_1995_Bor_1150_004b + 0xd)) {
     // String constant reference
    *(byte *)(unaff_BP + -1) = *(byte *)(unaff_BP + -1) | 4;
  }
  FUN_1000_3b69(*(undefined2 *)(unaff_BP + 4),*(undefined2 *)(unaff_BP + 6),
  // Register variable - x86 register passed by caller
                *(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10),uVar9,
                // Register variable - x86 register passed by caller
                *(uint *)(unaff_BP + -10) & 0x7fff,unaff_BP + -6);
                // Register variable - x86 register passed by caller
  if (0 < *(int *)(unaff_BP + -8)) {
  // Register variable - x86 register passed by caller
    if ((*(byte *)(unaff_BP + -1) & 1) == 0) {
      *(int *)(unaff_BP + -4) = *(int *)(unaff_BP + -4) + 1;
LAB_1000_20ce:
      uVar19 = FUN_1000_1f66();
      *(int *)pcVar7 = (int)uVar19;
      if ((*(byte *)(unaff_BP + -1) & 4) != 0) {
        *(int *)(pcVar7 + 2) = (int)((ulong)uVar19 >> 0x10);
      }
    }
    goto LAB_1000_1f83;
  }
  if (*(int *)(unaff_BP + -8) < 0) goto switchD_1000_2029_default;
  // Register variable - x86 register passed by caller
  goto switchD_1000_2029_caseD_0;
switchD_1000_2029_caseD_15:
  *(byte *)(unaff_BP + -1) = *(byte *)(unaff_BP + -1) | 0x20;
  pbVar15 = pbVar13;
  goto LAB_1000_200e;
switchD_1000_2029_caseD_11:
  if ((*(byte *)(unaff_BP + -1) & 1) == 0) goto LAB_1000_20ce;
  goto LAB_1000_1f83;
LAB_1000_2392:
  *(int *)(unaff_BP + -6) = *(int *)(unaff_BP + -6) + 1;
  iVar5 = (*(code *)*(undefined2 *)(unaff_BP + 4))
                    (*(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10));
                    // Register variable - x86 register passed by caller
  if (iVar5 < 1) {
    if (iVar5 != 0) {
switchD_1000_2029_default:
      (*(code *)*(undefined2 *)(unaff_BP + 6))
      // Register variable - x86 register passed by caller
                (0xffff,*(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10));
                // Register variable - x86 register passed by caller
      *(int *)(unaff_BP + -4) = *(int *)(unaff_BP + -4) - (uint)(*(int *)(unaff_BP + -4) == 0);
switchD_1000_2029_caseD_0:
      return *(undefined2 *)(unaff_BP + -4);
      // Register variable - x86 register passed by caller
    }
LAB_1000_23b2:
                    /* WARNING: Could not recover jumptable at 0x100023b6. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar9 = (*(code *)(pcVar16 + 3))();
    return uVar9;
  }
  if (((char)iVar5 < '\0') || (*(char *)(iVar5 + 0x4670) != '\x01')) goto LAB_1000_23b2;
  goto LAB_1000_2392;
switchD_1000_2029_caseD_6:
  if ((*(byte *)(unaff_BP + -1) & 1) == 0) {
    FUN_1000_1f66();
  }
  iVar5 = *(int *)(unaff_BP + -10);
  bVar17 = iVar5 == 0;
  if (iVar5 < 0) {
    iVar5 = 1;
  }
  if (bVar17) goto LAB_1000_226a;
  goto LAB_1000_224b;
  while( true ) {
    if ((*(byte *)(unaff_BP + -1) & 1) == 0) {
      pcVar2 = pcVar7;
      pcVar7 = pcVar7 + 1;
      *pcVar2 = (char)iVar6;
    }
    iVar6 = iVar5 + -1;
    bVar17 = iVar5 < 1;
    iVar5 = iVar6;
    if (iVar6 == 0 || bVar17) break;
LAB_1000_224b:
    *(int *)(unaff_BP + -6) = *(int *)(unaff_BP + -6) + 1;
    iVar6 = (*(code *)*(undefined2 *)(unaff_BP + 4))
                      (*(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10));
                      // Register variable - x86 register passed by caller
    if (iVar6 < 0) goto switchD_1000_2029_default;
  }
LAB_1000_226a:
  if ((*(byte *)(unaff_BP + -1) & 1) == 0) {
    *(int *)(unaff_BP + -4) = *(int *)(unaff_BP + -4) + 1;
  }
  goto LAB_1000_1f83;
switchD_1000_2029_caseD_3:
LAB_1000_1f93:
  iVar5 = (int)(char)bVar10;
  *(int *)(unaff_BP + -6) = *(int *)(unaff_BP + -6) + 1;
  iVar6 = (*(code *)*(undefined2 *)(unaff_BP + 4))
                    (*(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10));
                    // Register variable - x86 register passed by caller
  if (iVar6 < 0) goto switchD_1000_2029_default;
  iVar6 = (int)(char)iVar6;
  if ((iVar5 < 0) || (*(char *)(iVar5 + 0x4670) != '\x01')) {
    if (iVar6 != iVar5) {
      (*(code *)*(undefined2 *)(unaff_BP + 6))
      // Register variable - x86 register passed by caller
                (iVar6,*(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10));
                // Register variable - x86 register passed by caller
      *(int *)(unaff_BP + -6) = *(int *)(unaff_BP + -6) + -1;
      goto switchD_1000_2029_caseD_0;
    }
  }
  else {
    while ((-1 < (char)iVar6 && (*(char *)(iVar6 + 0x4670) == '\x01'))) {
      *(int *)(unaff_BP + -6) = *(int *)(unaff_BP + -6) + 1;
      iVar6 = (*(code *)*(undefined2 *)(unaff_BP + 4))
                        (*(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10));
                        // Register variable - x86 register passed by caller
      if (iVar6 < 1) goto switchD_1000_2029_default;
    }
    (*(code *)*(undefined2 *)(unaff_BP + 6))
    // Register variable - x86 register passed by caller
              (iVar6,*(undefined2 *)(unaff_BP + 8),*(undefined2 *)(unaff_BP + 10));
              // Register variable - x86 register passed by caller
    *(int *)(unaff_BP + -6) = *(int *)(unaff_BP + -6) + -1;
  }
  goto LAB_1000_1f86;
}



