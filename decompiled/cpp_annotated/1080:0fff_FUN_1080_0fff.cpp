//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:0fff_FUN_1080_0fff.c
// Function: 1080:0fff_FUN_1080_0fff
// Address: 1080:0fff
// Segment: 1080 - Code segment - Additional application functions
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

/* Function: FUN_1080_0fff at 1080:0fff */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_0fff(undefined2 **param_1,undefined2 param_2,undefined2 **param_3)

{
  int iVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 **local_a;
  
  FUN_1000_41cb();
  local_a = param_1;
  FUN_1090_0000(&local_a);
  for (iVar1 = 0; iVar1 < 0x14; iVar1 = iVar1 + 1) {
    if (*(int *)(iVar1 * 8 + 0x61e6) != 0 || *(int *)(iVar1 * 8 + 0x61e8) != 0) {
      local_a = param_3;
      FUN_10c0_05af(*(undefined2 *)(iVar1 * 8 + 0x61e6),*(undefined2 *)(iVar1 * 8 + 0x61e8));
    }
  }
  local_a = &local_a;
  FUN_1090_003a();
  return;
}



