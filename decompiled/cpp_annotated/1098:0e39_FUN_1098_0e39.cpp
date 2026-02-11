//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:0e39_FUN_1098_0e39.c
// Function: 1098:0e39_FUN_1098_0e39
// Address: 1098:0e39
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_0e39 at 1098:0e39 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_0e39(int *param_1,int *param_2)

{
  int iVar1;
  int unaff_SS;
  // Register variable - x86 register passed by caller
  int *local_c;
  int **local_a;
  
  FUN_1000_41cb();
  if ((*param_1 == 0) && (((int *)param_1)[10] != 0)) {
    iVar1 = ((int *)param_1)[10];
    local_a = &local_c;
    local_c = (int *)0x1000;
    GETCLIENTRECT();
    // Get client rect - Retrieves client area dimensions
    ((int *)param_2)[1] = (int)local_c;
    ((int *)param_2)[3] = unaff_SS;
    *param_2 = (int)local_a;
    ((int *)param_2)[2] = iVar1;
    local_a = (int **)(int *)param_2;
    local_c = param_1._2_2_;
    FUN_1098_1192((int *)param_1);
    local_a = (int **)((int *)param_2 + 2);
    local_c = param_1._2_2_;
    FUN_1098_1192((int *)param_1);
  }
  else {
    local_c = (int *)param_1 + 6;
    local_a = (int **)param_1._2_2_;
    FUN_1000_480f();
  }
  return;
}



