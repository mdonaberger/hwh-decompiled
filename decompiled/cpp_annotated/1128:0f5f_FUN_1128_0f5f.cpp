//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:0f5f_FUN_1128_0f5f.c
// Function: 1128:0f5f_FUN_1128_0f5f
// Address: 1128:0f5f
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

/* Function: FUN_1128_0f5f at 1128:0f5f */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_0f5f(undefined2 param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FUN_1128_0f40();
  _local_8 = CONCAT22(in_DX,iVar1);
  if (_local_8 != 0) {
    *(undefined4 *)(iVar1 + 7) = param_2;
  }
  return;
}



