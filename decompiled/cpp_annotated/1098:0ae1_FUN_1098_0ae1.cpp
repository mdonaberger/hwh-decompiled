//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:0ae1_FUN_1098_0ae1.c
// Function: 1098:0ae1_FUN_1098_0ae1
// Address: 1098:0ae1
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

/* Function: FUN_1098_0ae1 at 1098:0ae1 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_0ae1(void)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1128_0f01();
  uVar3 = uVar1;
  uVar2 = GETDC();
  // Get DC - Retrieves device context for window
  FUN_1098_0b24(uVar1,uVar2,0,uVar3);
  return;
}



