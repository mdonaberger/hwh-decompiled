//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:042c_FUN_1000_042c.c
// Function: 1000:042c_FUN_1000_042c
// Address: 1000:042c
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   UI initialization - Sets up user interface elements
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

/* Function: FUN_1000_042c at 1000:042c */

uint __cdecl16near  // Near call - same segment (16-bit)
FUN_1000_042c(code *param_1,code *param_2,undefined2 param_3,undefined2 param_4,int param_5,
             int *param_6,undefined2 *param_7)

{
  int iVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  int iVar5;
  int iVar6;
  char cVar7;
  byte bVar8;
  byte bVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  int iVar14;
  undefined2 local_10;
  int local_e;
  char local_b;
  
  bVar2 = true;
  bVar3 = false;
  bVar4 = false;
  local_b = '\0';
  local_e = 0;
  local_10 = 1;
  bVar9 = *DAT_1150_4a36;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  uVar11 = 0x8000;
  uVar12 = 0xfffe;
  do {
    local_e = local_e + 1;
    uVar10 = (*param_1)(param_3,param_4);
    if ((int)uVar10 < 0) {
      local_10 = 0xffff;
      goto LAB_1000_0578;
    }
    cVar7 = (char)uVar10;
    uVar10 = (uint)cVar7;
  } while (((uVar10 & 0x80) == 0) && ((*(byte *)(uVar10 + 0x4a73) & 1) != 0));
  iVar14 = param_5 + -1;
  if (0 < param_5) {
    if ((cVar7 != '+') && (uVar13 = uVar12, iVar1 = local_e, cVar7 != '-')) goto LAB_1000_04d3;
    bVar3 = true;
    param_5 = iVar14;
    while (iVar14 = param_5 + -1, 0 < param_5) {
      iVar1 = local_e + 1;
      uVar10 = (*param_1)(param_3,param_4);
      uVar13 = uVar12;
      if ((bVar2) && (bVar3)) {
        if ((char)uVar10 == 'I') {
          uVar10 = (*param_1)(param_3,param_4);
          iVar1 = param_5 + -2;
          iVar5 = iVar1;
          iVar6 = local_e + 2;
          if ((iVar14 < 1) || ((char)uVar10 != 'N')) goto LAB_1000_0573;
          local_e = local_e + 3;
          uVar10 = (*param_1)(param_3,param_4);
          iVar5 = param_5 + -3;
          iVar6 = local_e;
          if ((iVar1 < 1) || ((char)uVar10 != 'F')) goto LAB_1000_0573;
          goto LAB_1000_069d;
        }
        if ((char)uVar10 == 'N') {
          uVar10 = (*param_1)(param_3,param_4);
          iVar1 = param_5 + -2;
          iVar5 = iVar1;
          iVar6 = local_e + 2;
          if ((iVar14 < 1) || ((char)uVar10 != 'A')) goto LAB_1000_0573;
          local_e = local_e + 3;
          uVar10 = (*param_1)(param_3,param_4);
          iVar5 = param_5 + -3;
          iVar6 = local_e;
          if ((iVar1 < 1) || ((char)uVar10 != 'N')) goto LAB_1000_0573;
          goto LAB_1000_069d;
        }
      }
LAB_1000_04d3:
      local_e = iVar1;
      param_5 = iVar14;
      bVar2 = false;
      bVar8 = (byte)uVar10;
      uVar12 = uVar13;
      if (bVar8 == bVar9) {
        if (uVar11 != 0x8000) goto LAB_1000_0594;
        uVar11 = 0;
        if (0 < (int)uVar13) {
          uVar11 = uVar13;
        }
      }
      else {
        if ((0x39 < bVar8) || (bVar8 < 0x30)) goto LAB_1000_0594;
        uVar12 = uVar13 + 1;
        if ((uVar12 == 0 || (int)uVar13 < -1) &&
           ((uVar12 = 1, bVar8 == 0x30 && (uVar12 = 0xffff, uVar11 != 0x8000)))) {
          uVar11 = uVar11 - 1;
        }
      }
    }
  }
  param_5 = iVar14;
  uVar10 = 0x65;
LAB_1000_0594:
  iVar5 = param_5;
  iVar6 = local_e;
  if (uVar12 == 0xfffe) {
LAB_1000_0573:
    local_e = iVar6;
    param_5 = iVar5;
    local_10 = 0;
LAB_1000_0578:
    if (-1 < param_5) {
      uVar10 = (*param_2)(uVar10,param_3,param_4);
      local_e = local_e + -1;
    }
  }
  else {
    if (uVar11 == 0x8000) {
      uVar11 = uVar12;
    }
    iVar14 = 0;
    if (((char)uVar10 == 'E') || ((char)uVar10 == 'e')) {
      iVar1 = param_5 + -1;
      if (0 < param_5) {
        local_e = local_e + 1;
        uVar10 = (*param_1)(param_3,param_4);
        param_5 = iVar1;
        if ((char)uVar10 != '+') {
          if ((char)uVar10 != '-') goto LAB_1000_05e4;
          bVar4 = true;
        }
        while (0 < param_5) {
          local_e = local_e + 1;
          uVar10 = (*param_1)(param_3,param_4);
          param_5 = param_5 + -1;
LAB_1000_05e4:
          bVar9 = (byte)uVar10;
          if ((0x39 < bVar9) || (bVar9 < 0x30)) goto LAB_1000_0605;
          uVar10 = iVar14 * 10;
          iVar14 = (int)(char)(bVar9 - 0x30) + uVar10;
          if (0x1344 < iVar14) {
            iVar14 = 0;
            local_b = '\x01';
          }
        }
      }
    }
    else {
LAB_1000_0605:
      uVar10 = (*param_2)(uVar10,param_3,param_4);
      local_e = local_e + -1;
    }
    if (bVar4) {
      iVar14 = -iVar14;
      local_b = -local_b;
    }
    if (-1 < (int)uVar12) {
      uVar10 = uVar11 + iVar14;
      if (local_b == '\x01') {
        uVar10 = 0xffff;
      }
      else if (local_b != -1) {
        if (0x12 < uVar12) {
          uVar12 = 0x12;
        }
        uVar10 = iVar14 + (uVar11 - uVar12);
        if (uVar10 != 0) {
          if ((int)uVar10 < 0) {
            uVar10 = -uVar10;
          }
          FUN_1000_0e08();
        }
        goto LAB_1000_069d;
      }
      local_10 = 2;
    }
  }
LAB_1000_069d:
  *param_6 = *param_6 + local_e;
  *param_7 = local_10;
  return uVar10;
}



