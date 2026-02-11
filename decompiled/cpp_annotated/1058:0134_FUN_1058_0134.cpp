//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1058:0134_FUN_1058_0134.c
// Function: 1058:0134_FUN_1058_0134
// Address: 1058:0134
// Segment: 1058 - Unknown segment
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

/* Function: FUN_1058_0134 at 1058:0134 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1058_0134(undefined2 param_1,undefined2 param_2,undefined1 param_3)

{
  undefined2 *puVar1;
  undefined1 extraout_AH;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  puVar1 = (undefined2 *)((int)*(undefined4 *)((int)*(undefined4 *)0x6350 + 1) + 0xc);
  (*(code *)*puVar1)(0x1000,*(undefined2 *)0x6350,*(undefined2 *)0x6352,param_1,param_2,
                     CONCAT11(extraout_AH,param_3));
  FUN_1058_0000();
  return;
}



