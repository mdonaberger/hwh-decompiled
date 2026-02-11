//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:1f68_FUN_1120_1f68.c
// Function: 1120:1f68_FUN_1120_1f68
// Address: 1120:1f68
// Segment: 1120 - Code segment - Additional system functions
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

/* Function: FUN_1120_1f68 at 1120:1f68 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1120_1f68(undefined2 param_1,undefined2 param_2,undefined1 param_3,undefined2 param_4)

{
  undefined1 extraout_AH;
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1120_1cd9(param_1,param_2,CONCAT11(extraout_AH,param_3),param_4);
  if (CONCAT22(in_DX,uVar1) != 0) {
    CREATEPALETTE(0x1000,uVar1);
    FUN_1120_1a7a();
    return in_DX;
    // Register variable - x86 register passed by caller
  }
  return 0;
}



