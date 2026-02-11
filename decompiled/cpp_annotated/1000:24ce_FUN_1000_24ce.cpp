//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:24ce_FUN_1000_24ce.c
// Function: 1000:24ce_FUN_1000_24ce
// Address: 1000:24ce
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Data sanitize - Sanitizes data for security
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

/* Function: FUN_1000_24ce at 1000:24ce */

/* WARNING (jumptable): Unable to track spacebase fully for stack */

undefined2 FUN_1000_24ce(void)

{
  char *pcVar1;
  uint *puVar2;
  undefined1 *puVar3;
  char cVar4;
  undefined2 *puVar5;
  uint uVar6;
  int *piVar7;
  char cVar8;
  char cVar9;
  undefined2 uVar10;
  uint uVar11;
  byte bVar14;
  int iVar12;
  int iVar13;
  int extraout_DX;
  int extraout_DX_00;
  int extraout_DX_01;
  int iVar15;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  char *pcVar16;
  char *pcVar17;
  int *piVar18;
  undefined1 *puVar19;
  uint *puVar20;
  int *piVar21;
  undefined2 uVar22;
  char *pcVar23;
  char *unaff_SS;
  // Register variable - x86 register passed by caller
  bool bVar24;
  
  *(int *)(unaff_BP + -4) = unaff_BP + -0x96;
LAB_1000_24d7:
  pcVar17 = (char *)*(undefined2 *)(unaff_BP + -4);
LAB_1000_24da:
  uVar22 = (undefined2)((ulong)*(undefined4 *)(unaff_BP + 6) >> 0x10);
  pcVar23 = (char *)(char *)*(undefined4 *)(unaff_BP + 6);
LAB_1000_24dd:
  pcVar16 = pcVar23 + 1;
  cVar9 = *pcVar23;
  if (cVar9 == '\0') goto LAB_1000_28dd;
  if (cVar9 == '%') {
    *(int *)(unaff_BP + -0x10) = (int)pcVar16;
    pcVar1 = pcVar16;
    pcVar16 = pcVar23 + 2;
    cVar9 = *pcVar1;
    if (cVar9 != '%') goto code_r0x10002501;
  }
  *pcVar17 = cVar9;
  pcVar17 = pcVar17 + 1;
  pcVar1 = (char *)(unaff_BP + -0x14);
  cVar9 = *pcVar1;
  *pcVar1 = *pcVar1 + -1;
  pcVar23 = pcVar16;
  if (*pcVar1 == '\0' || SBORROW1(cVar9,'\x01') != *pcVar1 < '\0') {
    FUN_1000_249a();
  }
  goto LAB_1000_24dd;
code_r0x10002501:
  *(undefined2 *)(unaff_BP + -4) = pcVar17;
  uVar11 = 0;
  *(undefined2 *)(unaff_BP + -0xe) = 0;
  *(undefined2 *)(unaff_BP + -2) = 0x20;
  *(undefined1 *)(unaff_BP + -0xb) = 0;
  *(undefined2 *)(unaff_BP + -8) = 0xffff;
  *(undefined2 *)(unaff_BP + -10) = 0xffff;
  do {
    if (0x5f < (byte)(cVar9 - 0x20U)) goto switchD_1000_253b_caseD_13;
    cVar4 = *(char *)((byte)(cVar9 - 0x20U) + 0x46f7);
    cVar8 = cVar4 * '\x02';
    bVar14 = (byte)(uVar11 >> 8);
    pcVar23 = unaff_SS;
    switch(cVar4) {
    case '\0':
      if (bVar14 != 0) goto switchD_1000_253b_caseD_13;
      if (*(char *)(unaff_BP + -0xb) != '+') {
        *(char *)(unaff_BP + -0xb) = cVar9;
      }
      break;
    case '\x01':
      if (bVar14 != 0) goto switchD_1000_253b_caseD_13;
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 1;
      break;
    case '\x02':
      iVar15 = *(int *)*(undefined2 *)(unaff_BP + 4);
      *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 2;
      if (bVar14 < 2) {
        if (iVar15 < 0) {
          iVar15 = -iVar15;
          *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 2;
        }
        *(int *)(unaff_BP + -8) = iVar15;
        uVar11 = 0x300;
      }
      else {
        if (bVar14 != 4) goto switchD_1000_253b_caseD_13;
        *(int *)(unaff_BP + -10) = iVar15;
        uVar11 = 0x500;
      }
      break;
    case '\x03':
      if (bVar14 != 0) goto switchD_1000_253b_caseD_13;
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 2;
      break;
    case '\x04':
      if (3 < bVar14) goto switchD_1000_253b_caseD_13;
      uVar11 = 0x400;
      *(int *)(unaff_BP + -10) = *(int *)(unaff_BP + -10) + 1;
      break;
    case '\x05':
switchD_1000_253b_caseD_5:
      if (bVar14 < 3) {
        uVar11 = 0x200;
        LOCK();
        iVar15 = *(int *)(unaff_BP + -8);
        *(int *)(unaff_BP + -8) = (int)(char)(cVar9 + -0x30);
        UNLOCK();
        if (-1 < iVar15) {
          *(int *)(unaff_BP + -8) = *(int *)(unaff_BP + -8) + iVar15 * 10;
        }
      }
      else {
        if (bVar14 != 4) {
switchD_1000_253b_caseD_13:
          pcVar17 = (char *)*(undefined2 *)(unaff_BP + -0x10);
          uVar22 = *(undefined2 *)(unaff_BP + 8);
          do {
            FUN_1000_2491();
            pcVar1 = pcVar17;
            pcVar17 = pcVar17 + 1;
          } while (*pcVar1 != '\0');
LAB_1000_28dd:
          if (*(char *)(unaff_BP + -0x14) < 'P') {
          // Register variable - x86 register passed by caller
            FUN_1000_249a();
          }
          if (*(int *)(unaff_BP + -0x16) == 0) {
            uVar22 = *(undefined2 *)(unaff_BP + -0x12);
          }
          else {
            uVar22 = 0xffff;
          }
          return uVar22;
        }
        LOCK();
        iVar15 = *(int *)(unaff_BP + -10);
        *(int *)(unaff_BP + -10) = (int)(char)(cVar9 + -0x30);
        UNLOCK();
        if (iVar15 != 0) {
          *(int *)(unaff_BP + -10) = *(int *)(unaff_BP + -10) + iVar15 * 10;
        }
      }
      break;
    case '\x06':
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 0x10;
      goto LAB_1000_2573;
    case '\a':
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 0x100;
    case '\b':
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) & 0xffef;
      goto LAB_1000_2573;
    case '\t':
      if (bVar14 != 0) goto switchD_1000_253b_caseD_5;
      if ((*(uint *)(unaff_BP + -2) & 2) == 0) {
        *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 8;
        uVar11 = 0x100;
      }
      break;
    case '\n':
      goto switchD_1000_253b_caseD_a;
    case '\v':
      uVar22 = CONCAT11(8,cVar8);
      goto LAB_1000_2628;
    case '\f':
      uVar22 = CONCAT11(10,cVar8);
      goto LAB_1000_2628;
    case '\r':
      uVar22 = CONCAT11(0x10,cVar9 + -0x17);
LAB_1000_2628:
      *(undefined1 *)(unaff_BP + -0xb) = 0;
      *(char *)(unaff_BP + -5) = cVar9;
      iVar12 = 0;
      *(undefined1 *)(unaff_BP + -6) = 0;
      piVar21 = (int *)*(undefined2 *)(unaff_BP + 4);
      iVar15 = *piVar21;
      goto LAB_1000_264c;
    case '\x0e':
      *(char *)(unaff_BP + -5) = cVar9;
      *(undefined2 *)(unaff_BP + 6) = pcVar16;
      puVar19 = (undefined1 *)(unaff_BP + -0x46);
      puVar5 = (undefined2 *)*(int *)(unaff_BP + 4);
      uVar22 = *puVar5;
      *(undefined2 *)(unaff_BP + 4) = puVar5 + 1;
      if ((*(uint *)(unaff_BP + -2) & 0x20) != 0) {
        *(undefined2 *)(unaff_BP + 4) = puVar5 + 2;
        FUN_1000_2452(uVar22);
        puVar3 = puVar19;
        puVar19 = (undefined1 *)(unaff_BP + -0x45);
        *puVar3 = 0x3a;
      }
      FUN_1000_2452();
      *puVar19 = 0;
      *(undefined1 *)(unaff_BP + -6) = 0;
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) & 0xfffb;
      puVar20 = (uint *)(unaff_BP + -0x46);
      uVar11 = (int)puVar19 - (int)puVar20;
      goto LAB_1000_278d;
    case '\x0f':
      *(undefined2 *)(unaff_BP + 6) = pcVar16;
      *(char *)(unaff_BP + -5) = cVar9;
      uVar22 = *(undefined2 *)(unaff_BP + 4);
      uVar11 = *(uint *)(unaff_BP + -10);
      if ((int)uVar11 < 0) {
        uVar11 = 6;
      }
      uVar6 = *(uint *)(unaff_BP + -2);
      if ((*(uint *)(unaff_BP + -2) & 0x100) == 0) {
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 8;
        uVar10 = 6;
      }
      else {
        uVar10 = 8;
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 10;
      }
      thunk_FUN_1000_027e(uVar10,uVar6 & 1,cVar9,unaff_BP + -0x45,unaff_SS,uVar11,uVar22,unaff_SS);
      // Register variable - x86 register passed by caller
      puVar20 = (uint *)(unaff_BP + -0x45);
      goto LAB_1000_278d;
    case '\x10':
      *(undefined2 *)(unaff_BP + 6) = pcVar16;
      *(char *)(unaff_BP + -5) = cVar9;
      uVar11 = *(uint *)*(undefined2 *)(unaff_BP + 4);
      *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 2;
      puVar20 = (uint *)(unaff_BP + -0x45);
      *puVar20 = uVar11 & 0xff;
      uVar11 = 1;
      goto LAB_1000_27d0;
    case '\x11':
      *(undefined2 *)(unaff_BP + 6) = pcVar16;
      *(char *)(unaff_BP + -5) = cVar9;
      if ((*(uint *)(unaff_BP + -2) & 0x20) == 0) {
        puVar20 = *(uint **)(undefined4 *)*(undefined2 *)(unaff_BP + 4);
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 2;
        pcVar23 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
        bVar24 = puVar20 == (uint *)0x0;
      }
      else {
        puVar2 = (uint *)*(undefined4 *)*(undefined2 *)(unaff_BP + 4);
        pcVar23 = (char *)((ulong)puVar2 >> 0x10);
        puVar20 = (uint *)puVar2;
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 4;
        bVar24 = pcVar23 == (char *)0x0 && puVar20 == (uint *)0x0;
      }
      if (bVar24) {
        pcVar23 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
        puVar20 = (uint *)&DAT_1150_46f0;
        // Data reference: segment 1150 (Data segment - Global data and strings)
      }
      FUN_1000_2484();
      if (*(uint *)(unaff_BP + -10) < uVar11) {
      // Register variable - x86 register passed by caller
        uVar11 = *(uint *)(unaff_BP + -10);
      }
      goto LAB_1000_27d0;
    case '\x12':
      *(undefined2 *)(unaff_BP + 6) = pcVar16;
      if ((*(uint *)(unaff_BP + -2) & 0x20) == 0) {
        piVar21 = *(int **)(undefined4 *)*(undefined2 *)(unaff_BP + 4);
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 2;
        pcVar17 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
      }
      else {
        piVar7 = (int *)*(undefined4 *)*(undefined2 *)(unaff_BP + 4);
        pcVar17 = (char *)((ulong)piVar7 >> 0x10);
        piVar21 = (int *)piVar7;
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 4;
      }
      *piVar21 = (uint)(byte)(0x50 - *(char *)(unaff_BP + -0x14)) + *(int *)(unaff_BP + -0x12);
      if ((*(uint *)(unaff_BP + -2) & 0x10) != 0) {
        piVar21[1] = 0;
      }
      goto LAB_1000_24d7;
    default:
      goto switchD_1000_253b_caseD_13;
    case '\x16':
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) & 0xffdf;
      goto LAB_1000_2573;
    case '\x17':
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 0x20;
LAB_1000_2573:
      uVar11 = 0x500;
    }
    pcVar1 = pcVar16;
    pcVar16 = pcVar16 + 1;
    cVar9 = *pcVar1;
  } while( true );
switchD_1000_253b_caseD_a:
  uVar22 = CONCAT11(10,cVar8);
  *(undefined1 *)(unaff_BP + -6) = 1;
  *(char *)(unaff_BP + -5) = cVar9;
  piVar21 = (int *)*(undefined2 *)(unaff_BP + 4);
  iVar15 = *piVar21;
  iVar12 = iVar15 >> 0xf;
LAB_1000_264c:
  piVar18 = piVar21 + 1;
  *(undefined2 *)(unaff_BP + 6) = pcVar16;
  if ((*(uint *)(unaff_BP + -2) & 0x10) != 0) {
    iVar12 = *piVar18;
    piVar18 = piVar21 + 2;
  }
  *(undefined2 *)(unaff_BP + 4) = piVar18;
  puVar20 = (uint *)(unaff_BP + -0x45);
  if ((iVar15 == 0) && (iVar12 == 0)) {
    if (*(int *)(unaff_BP + -10) != 0) goto LAB_1000_267d;
    *(char *)puVar20 = '\0';
  }
  else {
    *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 4;
LAB_1000_267d:
    FUN_1000_3a9a(uVar22,*(undefined1 *)(unaff_BP + -6),(char)((uint)uVar22 >> 8),puVar20,unaff_SS,
    // Register variable - x86 register passed by caller
                  iVar15,iVar12);
  }
  if (*(int *)(unaff_BP + -10) < 0) {
  // Register variable - x86 register passed by caller
LAB_1000_278d:
    if (((*(uint *)(unaff_BP + -2) & 8) != 0) && (0 < *(int *)(unaff_BP + -8))) goto LAB_1000_279b;
  }
  else {
LAB_1000_279b:
    FUN_1000_2484();
    if ((char)*puVar20 == '-') {
      uVar11 = uVar11 - 1;
    }
    if (extraout_DX - uVar11 != 0 && (int)uVar11 <= extraout_DX) {
      *(int *)(unaff_BP + -0xe) = extraout_DX - uVar11;
    }
  }
  if ((char)*puVar20 != '-') {
    if (*(char *)(unaff_BP + -0xb) == '\0') goto LAB_1000_27cd;
    puVar20 = (uint *)((int)puVar20 + -1);
    *(char *)puVar20 = *(char *)(unaff_BP + -0xb);
  }
  if ((0 < *(int *)(unaff_BP + -0xe)) && (uVar11 = *(uint *)(unaff_BP + -10), (int)uVar11 < 0)) {
    *(int *)(unaff_BP + -0xe) = *(int *)(unaff_BP + -0xe) + -1;
  }
LAB_1000_27cd:
  FUN_1000_2484();
LAB_1000_27d0:
  pcVar17 = (char *)*(undefined2 *)(unaff_BP + -4);
  iVar15 = *(int *)(unaff_BP + -8);
  if ((*(uint *)(unaff_BP + -2) & 5) == 5) {
    cVar9 = *(char *)(unaff_BP + -5);
    if (cVar9 == 'o') {
      if (*(int *)(unaff_BP + -0xe) < 1) {
      // Register variable - x86 register passed by caller
        *(undefined2 *)(unaff_BP + -0xe) = 1;
      }
    }
    else if ((cVar9 == 'x') || (cVar9 == 'X')) {
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 0x40;
      iVar15 = iVar15 + -2;
      piVar7 = (int *)(unaff_BP + -0xe);
      iVar12 = *piVar7;
      *piVar7 = *piVar7 + -2;
      if (SBORROW2(iVar12,2) != *piVar7 < 0) {
        *(undefined2 *)(unaff_BP + -0xe) = 0;
      }
    }
  }
  iVar12 = uVar11 + *(int *)(unaff_BP + -0xe);
  if ((*(uint *)(unaff_BP + -2) & 2) == 0) {
    for (; iVar12 < iVar15; iVar15 = iVar15 + -1) {
      FUN_1000_2491();
    }
  }
  if ((*(uint *)(unaff_BP + -2) & 0x40) != 0) {
    FUN_1000_2491();
    FUN_1000_2491();
  }
  iVar13 = *(int *)(unaff_BP + -0xe);
  if (0 < iVar13) {
    iVar12 = iVar12 - iVar13;
    iVar15 = iVar15 - iVar13;
    cVar9 = (char)*puVar20;
    if (((cVar9 == '-') || (cVar9 == ' ')) || (cVar9 == '+')) {
      puVar20 = (uint *)((int)puVar20 + 1);
      FUN_1000_2491();
      iVar12 = iVar12 + -1;
      iVar15 = iVar15 + -1;
      iVar13 = extraout_DX_00;
    }
    for (; iVar13 != 0; iVar13 = iVar13 + -1) {
      FUN_1000_2491();
      iVar12 = extraout_DX_01;
    }
  }
  if (iVar12 != 0) {
    iVar15 = iVar15 - iVar12;
    do {
      puVar2 = puVar20;
      puVar20 = (uint *)((int)puVar20 + 1);
      *pcVar17 = (char)*puVar2;
      pcVar17 = pcVar17 + 1;
      pcVar1 = (char *)(unaff_BP + -0x14);
      cVar9 = *pcVar1;
      *pcVar1 = *pcVar1 + -1;
      if (*pcVar1 == '\0' || SBORROW1(cVar9,'\x01') != *pcVar1 < '\0') {
        FUN_1000_249a();
      }
      iVar12 = iVar12 + -1;
    } while (iVar12 != 0);
  }
  if (0 < iVar15) {
    do {
      FUN_1000_2491();
      iVar15 = iVar15 + -1;
    } while (iVar15 != 0);
  }
  goto LAB_1000_24da;
}



