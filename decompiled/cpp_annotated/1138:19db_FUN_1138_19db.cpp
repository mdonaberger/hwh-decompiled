//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:19db_FUN_1138_19db.c
// Function: 1138:19db_FUN_1138_19db
// Address: 1138:19db
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Display setup - Sets up display mode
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

/* Function: FUN_1138_19db at 1138:19db */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1138_19db(int param_1,undefined2 param_2,undefined2 param_3,undefined2 *param_4)

{
  int iVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  bool bVar2;
  undefined2 *local_4;
  
  bVar2 = (*(byte *)(param_1 + 4) & 6) != 0;
  iVar1 = FUN_1000_1b2b();
  local_4 = *(undefined2 **)*(undefined4 *)(iVar1 + 4);
  FUN_1138_19d6();
  for (; (local_4 != (undefined2 *)0xffff && (local_4 != param_4)); local_4 = (undefined2 *)*local_4
      ) {
    in_DX = (*(code *)local_4[1])(0x1000,param_1);
    if (in_DX == 0) {
      return 0;
    }
    if (bVar2) {
      iVar1 = FUN_1000_1b2b();
      *(undefined2 **)*(undefined4 *)(iVar1 + 4) = local_4;
    }
  }
  if (bVar2) {
    iVar1 = FUN_1000_1b2b();
    *(undefined2 **)*(undefined4 *)(iVar1 + 4) = local_4;
  }
  return 1;
}



