//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:14ba_FUN_1068_14ba.c
// Function: 1068:14ba_FUN_1068_14ba
// Address: 1068:14ba
// Segment: 1068 - Unknown segment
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

/* Function: FUN_1068_14ba at 1068:14ba */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_14ba(undefined4 param_1,char *param_2,undefined4 *param_3,char param_4)

{
  char *pcVar1;
  uint uVar2;
  long lVar3;
  char *pcVar4;
  uint in_DX;
  // Register variable - x86 register passed by caller
  int iVar5;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar6;
  char *pcVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if (*(long *)(iVar5 + 0x1d) < (long)param_2) {
    return 0;
  }
  if (*(long *)(iVar5 + 0x14) == 0) {
    if (param_3 != (undefined4 *)0x0) {
      *param_3 = param_2;
    }
    return iVar5;
  }
  lVar3 = *(long *)(iVar5 + 0x14);
  for (pcVar1 = (char *)0x0;
      (pcVar7 = (char *)pcVar1, iVar5 = (int)lVar3, uVar6 = (undefined2)((ulong)lVar3 >> 0x10),
      pcVar4 = (char *)0x0, lVar3 != 0 &&
      (pcVar4 = pcVar1 + *(long *)(iVar5 + 0x1d), (long)pcVar4 < (long)param_2));
      pcVar1 = pcVar1 + *(long *)(iVar5 + 0x1d)) {
    lVar3 = *(long *)(iVar5 + 0x10);
  }
  if ((param_4 == '\0') && (pcVar4 = pcVar1 + *(long *)(iVar5 + 0x1d), pcVar4 == param_2)) {
    if (*(long *)(iVar5 + 0x10) == 0) {
      pcVar7 = (char *)s_UseResFile_emulation_passed_refN_1150_1586 + 10;
      // String constant reference
      uVar2 = FUN_1068_0c92();
    }
    else {
      in_DX = *(uint *)(iVar5 + 0x12);
      uVar2 = *(uint *)(iVar5 + 0x10);
    }
    pcVar4 = (char *)(ulong)(uVar2 | in_DX);
    if ((uVar2 | in_DX) != 0) {
      uVar6 = (undefined2)((ulong)lVar3 >> 0x10);
      iVar5 = (int)lVar3;
      pcVar7 = pcVar7 + (int)*(undefined4 *)(iVar5 + 0x1d);
      if (*(long *)(iVar5 + 0x10) == 0) {
        pcVar7 = (char *)0x15c5;
        uVar2 = FUN_1068_0c92(iVar5);
      }
      else {
        uVar2 = *(uint *)(iVar5 + 0x10);
      }
      pcVar4 = (char *)(ulong)uVar2;
    }
  }
  iVar5 = FUN_1068_14ba(param_3._2_2_,(int)CONCAT31((int3)((ulong)pcVar4 >> 8),param_4),
                        (long)param_2 - (long)CONCAT22((undefined4 *)param_3,pcVar7));
  return iVar5;
}



