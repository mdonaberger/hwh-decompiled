//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:04d9_FUN_10b0_04d9.c
// Function: 10b0:04d9_FUN_10b0_04d9
// Address: 10b0:04d9
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_04d9 at 10b0:04d9 */

bool __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10b0_04d9(undefined2 param_1,undefined2 param_2,undefined2 param_3,code *param_4,
             undefined2 param_5)

{
  code *pcVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  code *local_8;
  
  FUN_1000_41cb();
  pcVar1 = (code *)FUN_10b0_0373();
  _local_8 = (code *)CONCAT22(in_DX,pcVar1);
  if (_local_8 != (code *)0x0) {
    _local_8 = (code *)CONCAT22(param_5,param_4);
    (*param_4)(0x1000,param_2,param_3);
  }
  return _local_8 != (code *)0x0;
}



