//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c8:022d_FUN_10c8_022d.c
// Function: 10c8:022d_FUN_10c8_022d
// Address: 10c8:022d
// Segment: 10c8 - Unknown segment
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

/* Function: FUN_10c8_022d at 10c8:022d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c8_022d(undefined4 *param_1,int param_2,char param_3)

{
  undefined4 uVar1;
  uint *puVar2;
  undefined4 uVar3;
  uint uVar4;
  uint *puVar5;
  int iVar6;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  uint uVar7;
  undefined2 uVar8;
  long local_20;
  undefined4 local_1c;
  long local_18;
  int local_14;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = *param_1;
  puVar2 = (uint *)*param_1;
  uVar3 = *param_1;
  uVar4 = *puVar2 << 8 | (int)*puVar2 >> 8 & 0xffU;
  uVar7 = uVar4;
  if (param_2 != 1) {
    uVar7 = *puVar2;
  }
  if ((uVar7 == 1) || (uVar7 == 2)) {
    *puVar2 = uVar4;
    if (uVar7 == 2) {
      uVar8 = (undefined2)((ulong)puVar2 >> 0x10);
      puVar5 = (uint *)puVar2;
      puVar5[2] = puVar5[2] << 8 | (int)puVar5[2] >> 8 & 0xffU;
      puVar5[3] = puVar5[3] << 8 | (int)puVar5[3] >> 8 & 0xffU;
      puVar5[4] = puVar5[4] << 8 | (int)puVar5[4] >> 8 & 0xffU;
      *(ulong *)(puVar5 + 5) =
           *(long *)(puVar5 + 5) << 0x18 | (*(long *)(puVar5 + 5) >> 8 & 0xffU) << 0x10 |
           (*(long *)(puVar5 + 5) >> 0x10 & 0xffU) << 8 | *(long *)(puVar5 + 5) >> 0x18 & 0xffU;
      *(ulong *)(puVar5 + 7) =
           *(long *)(puVar5 + 7) << 0x18 | (*(long *)(puVar5 + 7) >> 8 & 0xffU) << 0x10 |
           (*(long *)(puVar5 + 7) >> 0x10 & 0xffU) << 8 | *(long *)(puVar5 + 7) >> 0x18 & 0xffU;
      *(ulong *)(puVar5 + 9) =
           *(long *)(puVar5 + 9) << 0x18 | (*(long *)(puVar5 + 9) >> 8 & 0xffU) << 0x10 |
           (*(long *)(puVar5 + 9) >> 0x10 & 0xffU) << 8 | *(long *)(puVar5 + 9) >> 0x18 & 0xffU;
      *(ulong *)(puVar5 + 0xb) =
           *(long *)(puVar5 + 0xb) << 0x18 | (*(long *)(puVar5 + 0xb) >> 8 & 0xffU) << 0x10 |
           (*(long *)(puVar5 + 0xb) >> 0x10 & 0xffU) << 8 | *(long *)(puVar5 + 0xb) >> 0x18 & 0xffU;
      *(ulong *)(puVar5 + 0xd) =
           *(long *)(puVar5 + 0xd) << 0x18 | (*(long *)(puVar5 + 0xd) >> 8 & 0xffU) << 0x10 |
           (*(long *)(puVar5 + 0xd) >> 0x10 & 0xffU) << 8 | *(long *)(puVar5 + 0xd) >> 0x18 & 0xffU;
      *(ulong *)(puVar5 + 0xf) =
           *(long *)(puVar5 + 0xf) << 0x18 | (*(long *)(puVar5 + 0xf) >> 8 & 0xffU) << 0x10 |
           (*(long *)(puVar5 + 0xf) >> 0x10 & 0xffU) << 8 | *(long *)(puVar5 + 0xf) >> 0x18 & 0xffU;
    }
    else {
      uVar8 = (undefined2)((ulong)uVar1 >> 0x10);
      iVar6 = (int)uVar1;
      if (*(char *)(iVar6 + 0x28) == -1) {
        uVar7 = (uint)uVar3;
        iVar6 = (int)((ulong)uVar3 >> 0x10);
        if (param_2 != 1) {
          local_14 = *(int *)(uVar7 + 0x44);
          local_18 = *(long *)(uVar7 + 0x2a);
        }
        *(uint *)(uVar7 + 2) = *(int *)(uVar7 + 2) << 8 | *(int *)(uVar7 + 2) >> 8 & 0xffU;
        *(uint *)(uVar7 + 4) = *(int *)(uVar7 + 4) << 8 | *(int *)(uVar7 + 4) >> 8 & 0xffU;
        *(ulong *)(uVar7 + 6) =
             *(long *)(uVar7 + 6) << 0x18 | (*(long *)(uVar7 + 6) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 6) >> 0x10 & 0xffU) << 8 | *(long *)(uVar7 + 6) >> 0x18 & 0xffU;
        *(uint *)(uVar7 + 10) = *(int *)(uVar7 + 10) << 8 | *(int *)(uVar7 + 10) >> 8 & 0xffU;
        *(uint *)(uVar7 + 0xc) = *(int *)(uVar7 + 0xc) << 8 | *(int *)(uVar7 + 0xc) >> 8 & 0xffU;
        *(uint *)(uVar7 + 0xe) = *(int *)(uVar7 + 0xe) << 8 | *(int *)(uVar7 + 0xe) >> 8 & 0xffU;
        *(ulong *)(uVar7 + 0x10) =
             *(long *)(uVar7 + 0x10) << 0x18 | (*(long *)(uVar7 + 0x10) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x10) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x10) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x14) =
             *(long *)(uVar7 + 0x14) << 0x18 | (*(long *)(uVar7 + 0x14) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x14) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x14) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x18) =
             *(long *)(uVar7 + 0x18) << 0x18 | (*(long *)(uVar7 + 0x18) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x18) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x18) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x1c) =
             *(long *)(uVar7 + 0x1c) << 0x18 | (*(long *)(uVar7 + 0x1c) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x1c) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x1c) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x20) =
             *(long *)(uVar7 + 0x20) << 0x18 | (*(long *)(uVar7 + 0x20) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x20) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x20) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x24) =
             *(long *)(uVar7 + 0x24) << 0x18 | (*(long *)(uVar7 + 0x24) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x24) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x24) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x2a) =
             *(long *)(uVar7 + 0x2a) << 0x18 | (*(long *)(uVar7 + 0x2a) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x2a) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x2a) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x38) =
             *(long *)(uVar7 + 0x38) << 0x18 | (*(long *)(uVar7 + 0x38) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x38) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x38) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x3c) =
             *(long *)(uVar7 + 0x3c) << 0x18 | (*(long *)(uVar7 + 0x3c) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x3c) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x3c) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x40) =
             *(long *)(uVar7 + 0x40) << 0x18 | (*(long *)(uVar7 + 0x40) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x40) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x40) >> 0x18 & 0xffU;
        *(uint *)(uVar7 + 0x44) = *(int *)(uVar7 + 0x44) << 8 | *(int *)(uVar7 + 0x44) >> 8 & 0xffU;
        *(uint *)(uVar7 + 0x46) = *(int *)(uVar7 + 0x46) << 8 | *(int *)(uVar7 + 0x46) >> 8 & 0xffU;
        *(ulong *)(uVar7 + 0x48) =
             *(long *)(uVar7 + 0x48) << 0x18 | (*(long *)(uVar7 + 0x48) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x48) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x48) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x4c) =
             *(long *)(uVar7 + 0x4c) << 0x18 | (*(long *)(uVar7 + 0x4c) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x4c) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x4c) >> 0x18 & 0xffU;
        *(ulong *)(uVar7 + 0x50) =
             *(long *)(uVar7 + 0x50) << 0x18 | (*(long *)(uVar7 + 0x50) >> 8 & 0xffU) << 0x10 |
             (*(long *)(uVar7 + 0x50) >> 0x10 & 0xffU) << 8 |
             *(long *)(uVar7 + 0x50) >> 0x18 & 0xffU;
        if (param_2 == 1) {
          local_14 = *(int *)(uVar7 + 0x44);
          local_18 = *(long *)(uVar7 + 0x2a);
        }
        if ((param_3 != '\0') && (8 < local_14)) {
          local_1c = (uint *)CONCAT22((uint)(0xffab < uVar7) * 0x100 + iVar6,(uint *)(uVar7 + 0x54))
          ;
          for (local_20 = 0; local_20 < local_18; local_20 = local_20 + 1) {
            *local_1c = *local_1c << 8 | (int)*local_1c >> 8 & 0xffU;
            local_1c = (uint *)CONCAT22(local_1c._2_2_ +
                                        (uint)((uint *)0xfffd < (uint *)local_1c) * 0x100,
                                        (uint *)local_1c + 1);
          }
        }
      }
      else {
        *(uint *)(iVar6 + 2) = *(int *)(iVar6 + 2) << 8 | *(int *)(iVar6 + 2) >> 8 & 0xffU;
        *(uint *)(iVar6 + 4) = *(int *)(iVar6 + 4) << 8 | *(int *)(iVar6 + 4) >> 8 & 0xffU;
        *(ulong *)(iVar6 + 6) =
             *(long *)(iVar6 + 6) << 0x18 | (*(long *)(iVar6 + 6) >> 8 & 0xffU) << 0x10 |
             (*(long *)(iVar6 + 6) >> 0x10 & 0xffU) << 8 | *(long *)(iVar6 + 6) >> 0x18 & 0xffU;
        *(uint *)(iVar6 + 10) = *(int *)(iVar6 + 10) << 8 | *(int *)(iVar6 + 10) >> 8 & 0xffU;
        *(uint *)(iVar6 + 0xc) = *(int *)(iVar6 + 0xc) << 8 | *(int *)(iVar6 + 0xc) >> 8 & 0xffU;
        *(uint *)(iVar6 + 0xe) = *(int *)(iVar6 + 0xe) << 8 | *(int *)(iVar6 + 0xe) >> 8 & 0xffU;
        *(ulong *)(iVar6 + 0x10) =
             *(long *)(iVar6 + 0x10) << 0x18 | (*(long *)(iVar6 + 0x10) >> 8 & 0xffU) << 0x10 |
             (*(long *)(iVar6 + 0x10) >> 0x10 & 0xffU) << 8 |
             *(long *)(iVar6 + 0x10) >> 0x18 & 0xffU;
        *(ulong *)(iVar6 + 0x14) =
             *(long *)(iVar6 + 0x14) << 0x18 | (*(long *)(iVar6 + 0x14) >> 8 & 0xffU) << 0x10 |
             (*(long *)(iVar6 + 0x14) >> 0x10 & 0xffU) << 8 |
             *(long *)(iVar6 + 0x14) >> 0x18 & 0xffU;
        *(ulong *)(iVar6 + 0x18) =
             *(long *)(iVar6 + 0x18) << 0x18 | (*(long *)(iVar6 + 0x18) >> 8 & 0xffU) << 0x10 |
             (*(long *)(iVar6 + 0x18) >> 0x10 & 0xffU) << 8 |
             *(long *)(iVar6 + 0x18) >> 0x18 & 0xffU;
        *(ulong *)(iVar6 + 0x1c) =
             *(long *)(iVar6 + 0x1c) << 0x18 | (*(long *)(iVar6 + 0x1c) >> 8 & 0xffU) << 0x10 |
             (*(long *)(iVar6 + 0x1c) >> 0x10 & 0xffU) << 8 |
             *(long *)(iVar6 + 0x1c) >> 0x18 & 0xffU;
        *(ulong *)(iVar6 + 0x20) =
             *(long *)(iVar6 + 0x20) << 0x18 | (*(long *)(iVar6 + 0x20) >> 8 & 0xffU) << 0x10 |
             (*(long *)(iVar6 + 0x20) >> 0x10 & 0xffU) << 8 |
             *(long *)(iVar6 + 0x20) >> 0x18 & 0xffU;
        *(ulong *)(iVar6 + 0x24) =
             *(long *)(iVar6 + 0x24) << 0x18 | (*(long *)(iVar6 + 0x24) >> 8 & 0xffU) << 0x10 |
             (*(long *)(iVar6 + 0x24) >> 0x10 & 0xffU) << 8 |
             *(long *)(iVar6 + 0x24) >> 0x18 & 0xffU;
      }
    }
  }
  return;
}



