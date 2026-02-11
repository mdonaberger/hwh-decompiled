//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:1a93_FUN_1138_1a93.c
// Function: 1138:1a93_FUN_1138_1a93
// Address: 1138:1a93
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Font management - Manages fonts and text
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

/* Function: FUN_1138_1a93 at 1138:1a93 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_1a93(undefined2 param_1,undefined2 *param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_4e;
  undefined2 local_4c;
  undefined2 local_4a;
  undefined2 local_48;
  undefined2 local_40;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  if (param_2 == (undefined2 *)0x0) {
    local_4c = 0;
    local_4e = 0x26;
    local_48 = 0;
    local_4a = 2;
    local_40 = 0;
    param_2 = &local_4e;
  }
  param_2[2] = param_2[2] | 2;
  FUN_1138_19db(param_2,0,0,param_1);
  return;
}



