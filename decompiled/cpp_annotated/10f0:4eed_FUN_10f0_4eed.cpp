//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:4eed_FUN_10f0_4eed.c
// Function: 10f0:4eed_FUN_10f0_4eed
// Address: 10f0:4eed
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_4eed at 10f0:4eed */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_4eed(ulong param_1)

{
  uint uVar1;
  ulong uVar2;
  char cVar3;
  undefined2 uVar4;
  int iVar5;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar6;
  int local_8;
  
  uVar1 = FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  cVar3 = '\0';
  uVar6 = (undefined2)(param_1 >> 0x10);
  iVar5 = (int)param_1;
  uVar2 = (ulong)uVar1;
  if ((*(char *)(iVar5 + 2) == '\x01') && (uVar2 = param_1, (*(byte *)(iVar5 + 0x53) & 4) == 0)) {
    cVar3 = '\x01';
  }
  if (cVar3 == '\0') {
    if (*(char *)(iVar5 + 2) == '\x02') {
      uVar4 = *(undefined2 *)(iVar5 + 0x42);
      iVar5 = *(int *)(iVar5 + 0x40);
    }
    else {
      uVar4 = 0;
      iVar5 = 0;
    }
    _local_8 = CONCAT22(uVar4,iVar5);
    if ((_local_8 == 0) || ((*(byte *)((int)*(undefined4 *)(iVar5 + 0x4b) + 0x32) & 0x10) != 0)) {
      uVar2 = 0;
    }
    else {
      uVar2 = 1;
    }
    cVar3 = (char)uVar2;
  }
  return (int)CONCAT31((int3)(uVar2 >> 8),cVar3);
}



