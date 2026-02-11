//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:0106_FUN_1128_0106.c
// Function: 1128:0106_FUN_1128_0106
// Address: 1128:0106
// Segment: 1128 - Code segment - Additional system functions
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

/* Function: FUN_1128_0106 at 1128:0106 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_0106(undefined4 *param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 ****local_c;
  
  FUN_1000_41cb();
  local_c = &local_c;
  iVar1 = GETRGNBOX(0x1000);
  *(int *)((int)*param_1 + 4) = (int)local_c;
  *(undefined2 *)((int)*param_1 + 8) = param_2;
  *(undefined2 *)((int)*param_1 + 2) = unaff_SS;
  *(undefined2 *)((int)*param_1 + 6) = unaff_SI;
  if (iVar1 == 3) {
    _local_c = (char *)0xc;
    FUN_1120_0e6c((undefined4 *)param_1,param_1._2_2_);
    *(undefined2 *)((int)*param_1 + 10) = param_2;
    *(undefined2 *)*param_1 = 0x7fff;
  }
  else {
    _local_c = (char *)param_1;
    FUN_1128_00ac();
    _local_c = (char *)CONCAT22(param_2,(char *)s_AppEventMessage_1150_11da + 6);
    // String constant reference
    DELETEOBJECT();
  }
  return;
}



