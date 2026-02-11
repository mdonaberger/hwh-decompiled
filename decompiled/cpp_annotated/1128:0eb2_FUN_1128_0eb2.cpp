//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:0eb2_FUN_1128_0eb2.c
// Function: 1128:0eb2_FUN_1128_0eb2
// Address: 1128:0eb2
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

/* Function: FUN_1128_0eb2 at 1128:0eb2 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_0eb2(undefined2 param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1128_0f40(param_1);
  if (CONCAT22(in_DX,uVar1) != 0) {
    FUN_1128_0f1d(param_1,0,0);
    FUN_1128_0dcf(0,in_DX);
    // Register variable - x86 register passed by caller
  }
  return;
}



