//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:12f2_FUN_10e0_12f2.c
// Function: 10e0:12f2_FUN_10e0_12f2
// Address: 10e0:12f2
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

/* Function: FUN_10e0_12f2 at 10e0:12f2 */

/* WARNING: Removing unreachable block (ram,0x10e01489) */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_12f2(int *param_1,undefined4 param_2)

{
  uint uVar1;
  uint *puVar2;
  uint *puVar3;
  int iVar4;
  byte extraout_AH;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar5;
  undefined2 uVar6;
  long local_20;
  long local_1c;
  undefined2 local_18;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  puVar2 = *(uint **)param_1;
  uVar6 = (undefined2)((ulong)puVar2 >> 0x10);
  puVar3 = (uint *)puVar2;
  uVar1 = *puVar2;
  if (uVar1 == 1) {
    if ((char)puVar3[0x14] == -1) {
      uVar6 = (undefined2)((ulong)*(undefined4 *)param_1 >> 0x10);
      iVar4 = (int)*(undefined4 *)param_1;
      local_1c = *(long *)(iVar4 + 0x14) + 0x54;
      iVar5 = (int)((qword)(*(long *)(iVar4 + 0x1c) >> 0x10 & 0xffff) / 1000);
      local_20 = (long)(*(int *)(iVar4 + 0x44) / 8) * *(long *)(iVar4 + 0x2a);
      local_18 = *(undefined2 *)(iVar4 + 0x44);
    }
    else {
      local_1c = *(long *)(puVar3 + 10) + 0x2a;
      iVar5 = (int)((qword)(*(long *)(puVar3 + 0xe) >> 0x10 & 0xffff) / 1000);
      local_20 = *(long *)(puVar3 + 0xc);
      local_18 = 8;
    }
    iVar5 = iVar5 * 1000;
  }
  else {
    if (uVar1 != 2) {
      return uVar1 & 0xff00;
    }
    uVar6 = (undefined2)((ulong)*(undefined4 *)param_1 >> 0x10);
    iVar4 = (int)*(undefined4 *)param_1;
    local_1c = *(long *)(iVar4 + 10) + 0x24;
    iVar5 = (int)((ulong)*(undefined4 *)(iVar4 + 0x16) >> 0x10);
    local_20 = *(long *)(iVar4 + 0x12);
    local_18 = 8;
  }
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  *(long *)(iVar4 + 0x18) = local_1c;
  *(undefined4 *)(iVar4 + 8) = param_1;
  *(byte *)(iVar4 + 0x38) = *(byte *)(iVar4 + 0x38) & 0xf7;
  *(undefined1 *)(iVar4 + 0x38) = *(undefined1 *)(iVar4 + 0x38);
  *(int *)(iVar4 + 0x2e) = iVar5;
  *(undefined2 *)(iVar4 + 0x30) = local_18;
  *(long *)(iVar4 + 0x20) = local_20;
  iVar5 = *param_1;
  *(int *)(iVar4 + 0x12) = ((int *)param_1)[1];
  *(int *)(iVar4 + 0x10) = iVar5 + (int)local_1c;
  *(undefined4 *)(iVar4 + 0x14) = 0;
  FUN_10e0_0000((char *)s_zz_sps____d__stereo____d__size___1150_24dd);
  // String constant reference
  return (uint)CONCAT31((uint3)extraout_AH,1);
}



