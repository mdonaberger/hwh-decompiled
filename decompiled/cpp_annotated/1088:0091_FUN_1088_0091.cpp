//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1088:0091_FUN_1088_0091.c
// Function: 1088:0091_FUN_1088_0091
// Address: 1088:0091
// Segment: 1088 - Unknown segment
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

/* Function: FUN_1088_0091 at 1088:0091 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1088_0091(undefined1 param_1)

{
  undefined1 extraout_AH;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1088_0000(*(undefined2 *)0x62d2,*(undefined2 *)0x62d4,CONCAT11(extraout_AH,param_1));
  return;
}



