//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:2c51_FUN_1138_2c51.c
// Function: 1138:2c51_FUN_1138_2c51
// Address: 1138:2c51
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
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

/* Function: FUN_1138_2c51 at 1138:2c51 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1138_2c51(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 local_20;
  
  FUN_1138_3cdd();
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  FUN_1138_124c(param_1,param_2,iVar1,uVar2,*(undefined2 *)(iVar1 + 0x1e),
                *(undefined2 *)(iVar1 + 0x20),*(undefined2 *)(iVar1 + 0x22),param_4);
  FUN_1138_3d4e(local_20);
  return;
}



