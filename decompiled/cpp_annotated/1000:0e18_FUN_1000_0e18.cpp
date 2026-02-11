//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:0e18_FUN_1000_0e18.c
// Function: 1000:0e18_FUN_1000_0e18
// Address: 1000:0e18
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Character state - Manages character expressions/poses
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

/* Function: FUN_1000_0e18 at 1000:0e18 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1000_0e18(int param_1,undefined2 param_2,undefined2 param_3,undefined8 *param_4,
             undefined8 *param_5,undefined8 param_6)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined1 local_70 [80];
  int local_20;
  undefined2 local_1e;
  undefined2 local_1c;
  undefined8 local_1a;
  undefined8 local_12;
  undefined8 local_a;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_20 = param_1;
  local_1c = param_3;
  local_1e = param_2;
  if ((undefined8 *)param_4 == (undefined8 *)0x0 && param_4._2_2_ == 0) {
    local_1a = 0;
  }
  else {
    local_1a = *param_4;
  }
  if ((undefined8 *)param_5 == (undefined8 *)0x0 && param_5._2_2_ == 0) {
    local_12 = 0;
  }
  else {
    local_12 = *param_5;
  }
  local_a = param_6;
  iVar1 = FUN_1000_0dd8(&local_20);
  if (iVar1 == 0) {
    FUN_1000_32f7(local_70);
    if (((param_1 == 3) || (param_1 == 4)) || (param_1 == 2)) {
      DAT_1150_0030 = 0x22;
      // Data reference: segment 1150 (Data segment - Global data and strings)
    }
    else {
      DAT_1150_0030 = 0x21;
      // Data reference: segment 1150 (Data segment - Global data and strings)
    }
    FUN_1000_4ef9(local_70);
  }
  return;
}



