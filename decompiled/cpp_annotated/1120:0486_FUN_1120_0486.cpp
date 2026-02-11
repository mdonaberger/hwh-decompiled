//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:0486_FUN_1120_0486.c
// Function: 1120:0486_FUN_1120_0486
// Address: 1120:0486
// Segment: 1120 - Code segment - Additional system functions
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1120_0486 at 1120:0486 */

/* WARNING: Removing unreachable block (ram,0x11200573) */

char * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_0486(long param_1,char param_2,char param_3)

{
  ulong uVar1;
  bool bVar2;
  char cVar3;
  undefined2 uVar4;
  uint uVar5;
  int iVar6;
  undefined4 uVar7;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  uint uVar8;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  char *pcVar9;
  char *pcVar10;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long lVar11;
  undefined2 uVar12;
  int iVar13;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = param_1 + 0x10;
  pcVar9 = (char *)0x1000;
  do {
    if ((param_3 == '\0') && (uVar1 < 0x10000)) {
      bVar2 = true;
    }
    else {
      bVar2 = false;
    }
    param_1._0_2_ = (undefined2)uVar1;
    if (bVar2) {
      if (param_2 == '\0') {
        uVar4 = FUN_1000_4598((undefined2)param_1);
      }
      else {
        uVar4 = FUN_1000_45d6(1,(undefined2)param_1);
      }
      lVar11 = CONCAT22(in_DX,uVar4);
      pcVar10 = (char *)0x1000;
    }
    else {
      if (param_2 == '\0') {
        uVar5 = 0;
      }
      else {
        uVar5 = 0x40;
      }
      if (param_3 == '\0') {
        uVar8 = 0;
      }
      else {
        uVar8 = 0x2000;
      }
      uVar8 = uVar5 | 2 | uVar8;
      pcVar10 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      iVar6 = GLOBALALLOC(pcVar9,(undefined2)param_1,(char)(uVar1 >> 0x10));
      if (iVar6 == 0) {
        lVar11 = 0;
      }
      else {
        pcVar10 = (char *)s_AppEventMessage_1150_11da + 6;
        // String constant reference
        lVar11 = GLOBALLOCK((char *)s_AppEventMessage_1150_11da + 6,(char)iVar6,uVar8);
        // String constant reference
      }
    }
    in_DX = (undefined2)((ulong)lVar11 >> 0x10);
    if (lVar11 != 0) break;
    uVar12 = (undefined2)(uVar1 >> 0x10);
    uVar4 = in_DX;
    cVar3 = FUN_1120_0452((char)uVar1);
    lVar11 = CONCAT22(uVar4,uVar12);
    pcVar9 = pcVar10;
  } while (cVar3 != '\0');
  iVar6 = (int)((ulong)lVar11 >> 0x10);
  if (lVar11 == 0) {
    FUN_1120_02cf();
  }
  else {
    FUN_1120_02b4();
  }
  if ((char *)CONCAT22(iVar6,pcVar10) != (char *)0x0) {
    if (param_3 == '\0') {
      uVar7 = 0x11111111;
    }
    else {
      uVar7 = 0x33333333;
    }
    *(undefined4 *)CONCAT22(iVar6,pcVar10) = uVar7;
    iVar13 = iVar6;
    FUN_1120_0098((char)iVar6);
    *(ulong *)(iVar6 + 4) = uVar1;
    *(long *)0x3bda = *(long *)0x3bda + uVar1;
    if (*(long *)0x3be2 < *(long *)0x3bda) {
      *(undefined4 *)0x3be2 = *(undefined4 *)0x3bda;
    }
    *(long *)((char *)s_GetSaveFileName_1150_3bc5 + 0x11) =
    // String constant reference
         *(long *)((char *)s_GetSaveFileName_1150_3bc5 + 0x11) + 1;
         // String constant reference
    if (*(long *)0x3bde < *(long *)((char *)s_GetSaveFileName_1150_3bc5 + 0x11)) {
    // String constant reference
      *(undefined4 *)0x3bde = *(undefined4 *)((char *)s_GetSaveFileName_1150_3bc5 + 0x11);
      // String constant reference
    }
    pcVar10 = (char *)(iVar6 + 0x10);
  }
  return pcVar10;
}



