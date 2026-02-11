//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:3b69_FUN_1000_3b69.c
// Function: 1000:3b69_FUN_1000_3b69
// Address: 1000:3b69
// Segment: 1000 - Main code segment - Core application logic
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

/* Function: FUN_1000_3b69 at 1000:3b69 */

ulong __cdecl16near  // Near call - same segment (16-bit)
FUN_1000_3b69(code *param_1,code *param_2,undefined2 param_3,undefined2 param_4,uint param_5,
             int param_6,int *param_7,undefined2 *param_8)

{
  int iVar1;
  uint uVar2;
  long lVar3;
  ulong uVar4;
  ulong uVar5;
  int iVar6;
  char cVar7;
  byte bVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  bool bVar13;
  undefined2 uStack_10;
  char *pcStack_e;
  undefined2 local_8;
  int local_6;
  char local_3;
  
  local_3 = '\0';
  local_6 = 0;
  local_8 = 1;
  iVar1 = local_6;
  do {
    local_6 = iVar1;
    iVar1 = local_6 + 1;
    pcStack_e = (char *)param_4;
    uStack_10 = param_3;
    uVar9 = (*param_1)();
    if ((int)uVar9 < 0) goto LAB_1000_3c05;
    cVar7 = (char)uVar9;
    uVar9 = (uint)cVar7;
  } while (((uVar9 & 0x80) == 0) && ((*(byte *)(uVar9 + 0x4a73) & 1) != 0));
  if (param_6 < 1) {
LAB_1000_3c0c:
    local_6 = iVar1;
    local_8 = 0;
  }
  else {
    if (cVar7 != '+') {
      iVar6 = param_6 + -1;
      if (cVar7 == '-') {
        local_3 = '\x01';
        goto LAB_1000_3bb2;
      }
LAB_1000_3bca:
      local_6 = iVar1;
      param_6 = iVar6;
      uVar5 = 0;
      uVar4 = 0;
      bVar8 = (byte)uVar9;
      iVar1 = local_6;
      if (param_5 == 0) {
        param_5 = 10;
        if (bVar8 != 0x30) {
LAB_1000_3c5b:
          bVar13 = bVar8 < 0x30;
          pcStack_e = (char *)0x3c62;
          FUN_1000_3b3a();
          if (!bVar13) {
            uVar4 = (ulong)uVar9;
            goto LAB_1000_3c72;
          }
          goto LAB_1000_3c0c;
        }
        iVar1 = param_6 + -1;
        if (0 < param_6) {
          local_6 = local_6 + 1;
          pcStack_e = (char *)param_4;
          uStack_10 = param_3;
          uVar9 = (*param_1)();
          param_5 = 8;
          bVar8 = (byte)uVar9;
          param_6 = iVar1;
          if ((bVar8 == 0x78) || (bVar13 = bVar8 < 0x58, uVar5 = 0, bVar8 == 0x58)) {
            param_5 = 0x10;
            goto LAB_1000_3c72;
          }
LAB_1000_3c86:
          while( true ) {
            pcStack_e = (char *)s_Speech_initialization_failed__1150_3c7c + 0x11;
            // String constant reference
            FUN_1000_3b3a();
            uVar4 = uVar5;
            if (bVar13) break;
            uVar4 = (uVar5 & 0xffff) * (ulong)param_5 + CONCAT22((int)(uVar5 >> 0x10),uVar9);
            if ((int)(uVar4 >> 0x10) != 0) goto LAB_1000_3ca3;
LAB_1000_3c72:
            if (param_6 < 1) goto LAB_1000_3cd1;
            local_6 = local_6 + 1;
            pcStack_e = (char *)param_4;
            uStack_10 = param_3;
            uVar9 = (*param_1)();
            bVar13 = (undefined1 *)0xfffb < &uStack_10;
            uVar5 = uVar4;
            param_6 = param_6 + -1;
          }
LAB_1000_3cc1:
          pcStack_e = (char *)param_4;
          uStack_10 = param_3;
          (*param_2)(uVar9);
          local_6 = local_6 + -1;
        }
      }
      else {
        if ((0x24 < param_5) || ((byte)param_5 < 2)) goto LAB_1000_3c0c;
        if (bVar8 != 0x30) goto LAB_1000_3c5b;
        if ((byte)param_5 != 0x10) goto LAB_1000_3c72;
        iVar1 = param_6 + -1;
        if (0 < param_6) {
          local_6 = local_6 + 1;
          pcStack_e = (char *)param_4;
          uStack_10 = param_3;
          uVar9 = (*param_1)();
          bVar8 = (byte)uVar9;
          param_6 = iVar1;
          if (bVar8 == 0x78) goto LAB_1000_3c72;
          bVar13 = bVar8 < 0x58;
          if (bVar8 == 0x58) goto LAB_1000_3c72;
          goto LAB_1000_3c86;
        }
      }
LAB_1000_3cd1:
      if (local_3 != '\0') {
        uVar4 = CONCAT22(-(uint)((int)uVar4 != 0) - (int)(uVar4 >> 0x10),-(int)uVar4);
      }
      goto LAB_1000_3ce1;
    }
LAB_1000_3bb2:
    if (param_6 + -1 < 1) goto LAB_1000_3c0c;
    pcStack_e = (char *)param_4;
    uStack_10 = param_3;
    uVar9 = (*param_1)();
    iVar6 = param_6 + -2;
    iVar1 = local_6 + 2;
    if (-1 < (int)uVar9) goto LAB_1000_3bca;
LAB_1000_3c05:
    local_6 = iVar1;
    local_8 = 0xffff;
  }
  pcStack_e = (char *)param_4;
  uStack_10 = param_3;
  (*param_2)(uVar9);
  local_6 = local_6 + -1;
  uVar4 = 0;
LAB_1000_3ce1:
  *param_7 = *param_7 + local_6;
  *param_8 = local_8;
  return uVar4;
  while( true ) {
    local_6 = local_6 + 1;
    pcStack_e = (char *)param_4;
    uStack_10 = param_3;
    uVar9 = (*param_1)();
    bVar13 = (undefined1 *)0xfffb < &uStack_10;
    pcStack_e = (char *)s___engine_ini_1150_3cbc + 2;
    // String constant reference
    uVar11 = param_5;
    FUN_1000_3b3a();
    if (bVar13) goto LAB_1000_3cc1;
    lVar3 = (uVar4 & 0xffff) * (ulong)uVar11;
    uVar12 = (uint)((ulong)lVar3 >> 0x10);
    uVar10 = (uint)lVar3;
    lVar3 = (uVar4 >> 0x10) * (ulong)uVar11;
    uVar11 = (uint)CARRY2(uVar9,uVar10);
    uVar2 = (uint)lVar3 + uVar12;
    uVar4 = CONCAT22(uVar2 + uVar11,uVar9 + uVar10);
    param_6 = param_6 + -1;
    if ((char)((char)((ulong)lVar3 >> 0x10) + (char)((ulong)lVar3 >> 0x18) +
              (CARRY2((uint)lVar3,uVar12) || CARRY2(uVar2,uVar11))) != '\0') break;
LAB_1000_3ca3:
    if (param_6 < 1) goto LAB_1000_3cd1;
  }
  uVar4 = CONCAT22((local_3 != '\0') + 0x7fff,CONCAT11((local_3 != '\0') + -1,local_3 + -1));
  local_8 = 2;
  goto LAB_1000_3ce1;
}



