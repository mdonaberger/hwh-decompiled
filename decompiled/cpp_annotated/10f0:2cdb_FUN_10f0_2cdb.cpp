//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:2cdb_FUN_10f0_2cdb.c
// Function: 10f0:2cdb_FUN_10f0_2cdb
// Address: 10f0:2cdb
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

/* Function: FUN_10f0_2cdb at 10f0:2cdb */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_2cdb(undefined4 *param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  undefined4 *puVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *param_1 = param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  *(undefined1 *)((int)puVar3 + 6) = *(undefined1 *)(iVar2 + 0x52);
  *(undefined1 *)(iVar2 + 0x52) = 1;
  if (*(long *)(iVar2 + 0x40) == 0) {
    *(undefined2 *)(puVar3 + 1) = 0x100;
  }
  else {
    cVar1 = FUN_1120_1010(*(undefined2 *)(iVar2 + 0x40),*(undefined2 *)(iVar2 + 0x42));
    *(int *)(puVar3 + 1) = (int)cVar1;
    FUN_1120_0fd1(*(undefined2 *)(iVar2 + 0x40),*(undefined2 *)(iVar2 + 0x42));
  }
  return;
}



