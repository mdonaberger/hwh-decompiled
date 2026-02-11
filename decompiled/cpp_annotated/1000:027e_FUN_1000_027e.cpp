//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:027e_FUN_1000_027e.c
// Function: 1000:027e_FUN_1000_027e
// Address: 1000:027e
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Data validation - Checks data structure integrity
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

/* Function: FUN_1000_027e at 1000:027e */

void FUN_1000_027e(undefined2 param_1,char param_2,byte param_3,byte *param_4,uint param_5)

{
  byte *pbVar1;
  ulong uVar2;
  int iVar3;
  char *pcVar4;
  uint uVar5;
  byte bVar6;
  int iVar7;
  int iVar8;
  byte *pbVar9;
  byte *pbVar10;
  byte *pbVar11;
  byte *pbVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  byte local_34 [2];
  byte abStack_32 [43];
  byte local_7;
  uint local_6;
  int local_4;
  
  local_7 = *DAT_1150_4a36;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  if (0x28 < param_5) {
    param_5 = 0x28;
  }
  local_6 = param_5;
  if ((param_3 & 0xdf) == 0x46) {
    if (0x7fff < param_5) {
      param_5 = 0;
    }
LAB_1000_02c1:
    if ((param_3 & 0xdf) == 0x45) {
      param_5 = param_5 + 1;
    }
  }
  else if (0 < (int)param_5) goto LAB_1000_02c1;
  pbVar10 = local_34;
  iVar3 = FUN_1000_07ce(param_1,pbVar10);
  uVar13 = (undefined2)((ulong)param_4 >> 0x10);
  pbVar11 = (byte *)param_4;
  if (iVar3 == 0x7fff) {
    pcVar4 = (char *)s_No_such_device_1150_4922 + 9;
    // String constant reference
    if (local_4 != 0) {
      pcVar4 = (char *)s_No_such_device_1150_4922 + 0xb;
      // String constant reference
    }
    *(char **)param_4 = pcVar4;
    pbVar9 = pbVar11 + 4;
    (pbVar11 + 2)[0] = 0x4e;
    (pbVar11 + 2)[1] = 0x46;
    goto LAB_1000_041b;
  }
  if (iVar3 == 0x7ffe) {
    pcVar4 = (char *)s_String_reference_out_of_range_1150_4e18 + 0x13;
    // String constant reference
    if (local_4 != 0) {
      pcVar4 = (char *)s_String_reference_out_of_range_1150_4e18 + 0x15;
      // String constant reference
    }
    *(char **)param_4 = pcVar4;
    pbVar9 = pbVar11 + 4;
    *(uint *)(pbVar11 + 2) = CONCAT11((char)((uint)pcVar4 >> 8),0x41);
    goto LAB_1000_041b;
  }
  pbVar12 = pbVar11;
  if ((char)local_4 != '\0') {
    pbVar12 = pbVar11 + 1;
    *param_4 = 0x2d;
  }
  if ((param_3 & 0x5f) == 0x46) {
LAB_1000_0344:
    if (iVar3 < 0x29) {
      if (iVar3 < 1) {
        pbVar1 = pbVar12;
        pbVar12 = pbVar12 + 2;
        *(uint *)pbVar1 = CONCAT11(local_7,0x30);
        iVar7 = 1;
        iVar8 = iVar3;
        if (iVar3 != 0) {
          do {
            pbVar1 = pbVar12;
            pbVar12 = pbVar12 + 1;
            *pbVar1 = 0x30;
            iVar8 = iVar8 + 1;
            iVar3 = 0;
          } while (iVar8 != 0);
          goto LAB_1000_035e;
        }
      }
      else {
LAB_1000_035e:
        iVar7 = 0;
      }
      while( true ) {
        pbVar9 = pbVar12;
        pbVar1 = pbVar10;
        pbVar10 = pbVar10 + 1;
        if (*pbVar1 == 0) break;
        *pbVar9 = *pbVar1;
        iVar3 = iVar3 + -1;
        pbVar12 = pbVar9 + 1;
        if (iVar3 == 0) {
          pbVar9[1] = local_7;
          iVar7 = iVar7 + 1;
          pbVar12 = pbVar9 + 2;
        }
      }
      if (iVar7 + local_6 < param_5) {
        iVar8 = param_5 - (iVar7 + local_6);
        iVar3 = iVar3 + iVar8;
        for (; iVar8 != 0; iVar8 = iVar8 + -1) {
          pbVar1 = pbVar9;
          pbVar9 = pbVar9 + 1;
          *pbVar1 = 0x30;
        }
        iVar3 = iVar3 + -1;
        if (iVar3 != 0) goto LAB_1000_0389;
      }
      else {
LAB_1000_0389:
        if ((iVar3 != 1) && (param_2 == '\0')) {
          FUN_1000_025a();
        }
      }
      if (pbVar9 == pbVar11) {
        pbVar1 = pbVar9;
        pbVar9 = pbVar9 + 1;
        *pbVar1 = 0x30;
      }
      goto LAB_1000_041b;
    }
  }
  else if (((param_3 & 0x5f) != 0x45) && (-4 < iVar3)) {
    uVar5 = param_5;
    if (param_5 == 0) {
      uVar5 = 1;
    }
    if (iVar3 <= (int)uVar5) goto LAB_1000_0344;
  }
  pbVar10 = abStack_32;
  pbVar11 = pbVar12 + 1;
  *pbVar12 = local_34[0];
  bVar6 = local_34[1];
  if (bVar6 == 0) {
    if (param_2 != '\0') {
      pbVar1 = pbVar11;
      pbVar11 = pbVar12 + 2;
      *pbVar1 = local_7;
    }
  }
  else {
    pbVar1 = pbVar11;
    pbVar11 = pbVar12 + 2;
    *pbVar1 = local_7;
    do {
      pbVar1 = pbVar11;
      pbVar11 = pbVar11 + 1;
      *pbVar1 = bVar6;
      pbVar1 = pbVar10;
      pbVar10 = pbVar10 + 1;
      bVar6 = *pbVar1;
    } while (bVar6 != 0);
    if (param_2 == '\0') {
      FUN_1000_025a();
    }
  }
  *pbVar11 = param_3 & 0x20 | 0x45;
  bVar6 = 0x2b;
  uVar5 = iVar3 - 1;
  if (iVar3 < 1) {
    bVar6 = 0x2d;
    uVar5 = -uVar5;
  }
  pbVar10 = pbVar11 + 2;
  pbVar11[1] = bVar6;
  if (99 < uVar5) {
    if (999 < uVar5) {
      uVar2 = (ulong)(int)uVar5;
      uVar5 = (uint)(uVar2 % 1000);
      pbVar1 = pbVar10;
      pbVar10 = pbVar11 + 3;
      *pbVar1 = (char)(uVar2 / 1000) + 0x30;
    }
    pbVar1 = pbVar10;
    pbVar10 = pbVar10 + 1;
    *pbVar1 = (char)(uVar5 / 100) + 0x30;
    uVar5 = (uint)(char)(uVar5 % 100);
  }
  pbVar9 = pbVar10 + 2;
  *(char **)pbVar10 =
       (char *)s_GetSpriteEdText__non_text_sprite_1150_3021 + 0xf +
       // String constant reference
       CONCAT11((char)(uVar5 % 10),(char)(uVar5 / 10));
LAB_1000_041b:
  *pbVar9 = 0;
  return;
}



