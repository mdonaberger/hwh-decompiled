//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:6824_FUN_10f0_6824.c
// Function: 10f0:6824_FUN_10f0_6824
// Address: 10f0:6824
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

/* Function: FUN_10f0_6824 at 10f0:6824 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_6824(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined4 local_c;
  
  FUN_1000_41cb();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  local_c = *(undefined4 *)(iVar1 + 0x14);
  FUN_10f0_3e52(*(undefined2 *)(iVar1 + 0xc),*(undefined2 *)(iVar1 + 0xe));
  local_c = CONCAT22(&local_c,uVar2);
  FUN_10f0_67e0(iVar1);
  return;
}



