//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:0a79_FUN_1098_0a79.c
// Function: 1098:0a79_FUN_1098_0a79
// Address: 1098:0a79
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

/* Function: FUN_1098_0a79 at 1098:0a79 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_0a79(int param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1098_0a3c();
  _local_8 = CONCAT22(in_DX,uVar1);
  if (_local_8 != 0) {
    _local_8 = CONCAT22(in_DX,param_2);
    FUN_1098_0740(param_2,in_DX,param_5,param_3,param_4,param_6,param_7,param_1);
    // Register variable - x86 register passed by caller
    if (param_1 != 0) {
      _local_8 = CONCAT22(in_DX,in_DX);
      FUN_1128_0f5f(param_1,in_DX);
      // Register variable - x86 register passed by caller
    }
  }
  return local_8;
}



