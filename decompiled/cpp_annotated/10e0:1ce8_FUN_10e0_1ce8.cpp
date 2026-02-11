//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:1ce8_FUN_10e0_1ce8.c
// Function: 10e0:1ce8_FUN_10e0_1ce8
// Address: 10e0:1ce8
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_1ce8 at 10e0:1ce8 */

uint __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10e0_1ce8(int param_1,uint param_2,int param_3,long param_4,undefined4 *param_5)

{
  undefined2 uVar1;
  uint uVar2;
  int iVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  long lVar7;
  int iVar8;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  uint uVar9;
  uint uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  uint local_32;
  long local_14;
  undefined4 *puVar12;
  undefined4 *puVar13;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_5 != (undefined4 *)0x0) {
    *param_5 = 0;
  }
  puVar13 = (undefined4 *)
            CONCAT22(*(undefined2 *)(param_1 * 4 + 0x7594),
                     (undefined4 *)*(undefined2 *)(param_1 * 4 + 0x7592));
  while( true ) {
    puVar12 = (undefined4 *)puVar13;
    uVar11 = (undefined2)((ulong)puVar13 >> 0x10);
    if (((puVar13 == (undefined4 *)0x0) || ((long)puVar12[5] < (long)puVar12[8])) ||
       (puVar12[2] == 0)) break;
    *(byte *)(puVar12 + 0xe) = *(byte *)(puVar12 + 0xe) | 0x10;
    puVar13 = (undefined4 *)*puVar13;
  }
  if ((puVar13 != (undefined4 *)0x0) && (puVar12[2] == 0)) {
    FUN_10e0_16c4(puVar12,uVar11);
  }
  if (puVar13 == (undefined4 *)0x0) {
    uVar9 = 0;
  }
  else {
    uVar11 = (undefined2)((ulong)puVar13 >> 0x10);
    puVar12 = (undefined4 *)puVar13;
    if (*(int *)((int)puVar12 + 0x2e) < 0x2ee1) {
      iVar8 = 1;
    }
    else {
      iVar8 = 2;
    }
    lVar4 = (long)iVar8;
    lVar5 = (long)(*(int *)(puVar12 + 0xc) / 8);
    lVar6 = param_4 * lVar5 * lVar4;
    lVar7 = lVar6 / 4;
    iVar8 = (int)(lVar6 % 4);
    local_14 = puVar12[8] - puVar12[5];
    if (lVar7 < (long)(puVar12[8] - puVar12[5])) {
      local_14 = lVar7;
    }
    uVar2 = FUN_10e0_1bf9(puVar12,uVar11,local_14);
    lVar6 = ((0x10001e13 / lVar5) * 2) / lVar4;
    lVar7 = lVar6 * 2;
    uVar9 = (uint)lVar7;
    if (lVar4 == 1) {
      if (lVar5 == 1) {
        local_32 = 0;
        for (uVar9 = 0; (long)(int)uVar9 < 0x10001e13; uVar9 = uVar9 + 1) {
          iVar3 = (*(byte *)(uVar9 + uVar2) - 0x80) * 0x80;
          lVar7 = CONCAT22(iVar3,(int)lVar7);
          *(int *)(local_32 * 2 + param_2) = iVar3;
          local_32 = local_32 + 2;
        }
      }
      else {
        local_32 = 0;
        for (uVar9 = 0; (long)(int)uVar9 < 0x10001e13 / lVar5; uVar9 = uVar9 + 1) {
          uVar11 = *(undefined2 *)(uVar9 * 2 + uVar2);
          lVar7 = CONCAT22(uVar11,(int)lVar7);
          *(undefined2 *)(local_32 * 2 + param_2) = uVar11;
          local_32 = local_32 + 2;
        }
      }
      for (local_32 = 1; (long)(int)local_32 < lVar6 + -2; local_32 = local_32 + 2) {
        uVar9 = local_32 - 1;
        uVar2 = local_32 + 1;
        lVar7 = ((long)*(int *)(uVar9 * 2 + param_2) + (long)*(int *)(uVar2 * 2 + param_2)) / 2;
        *(undefined2 *)(local_32 * 2 + param_2) = (int)lVar7;
      }
      uVar2 = local_32 - 1;
      uVar9 = (uint)lVar7;
      *(undefined2 *)(local_32 * 2 + param_2) = *(undefined2 *)(uVar2 * 2 + param_2);
    }
    else if (lVar5 == 1) {
      for (uVar10 = 0; uVar9 = (uint)lVar7, (long)(int)uVar10 < 0x10001e13; uVar10 = uVar10 + 1) {
        iVar3 = (*(byte *)(uVar10 + uVar2) - 0x80) * 0x80;
        lVar7 = CONCAT22(iVar3,uVar9);
        *(int *)(uVar10 * 2 + param_2) = iVar3;
      }
    }
    else if (param_5 == (undefined4 *)0x0) {
      uVar9 = param_2;
      HMEMCPY();
    }
    else {
      *param_5 = CONCAT22(iVar8,uVar2);
    }
    uVar11 = (undefined2)((ulong)puVar13 >> 0x10);
    puVar12 = (undefined4 *)puVar13;
    puVar12[5] = &UNK_1000_1e13 + puVar12[5];
    if ((long)puVar12[8] <= (long)puVar12[5]) {
      *(undefined2 *)(*(int *)0x758c * 10 + param_1 * 2 + 0x75b0) =
           *(undefined2 *)((int)puVar12 + 0x36);
      iVar8 = *(int *)0x758c * 0x14 + param_1 * 4;
      uVar1 = *(undefined2 *)(puVar12 + 1);
      *(undefined2 *)(iVar8 + 0x75ee) = *(undefined2 *)((int)puVar12 + 6);
      *(undefined2 *)(iVar8 + 0x75ec) = uVar1;
    }
  }
  return uVar9;
}



