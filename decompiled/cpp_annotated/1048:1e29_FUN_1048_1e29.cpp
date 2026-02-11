//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1048:1e29_FUN_1048_1e29.c
// Function: 1048:1e29_FUN_1048_1e29
// Address: 1048:1e29
// Segment: 1048 - Unknown segment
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

/* Function: FUN_1048_1e29 at 1048:1e29 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1048_1e29(int param_1)

{
  char cVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = *(undefined2 *)0x1236;
  cVar1 = FUN_1048_1d3a(param_1);
  if (cVar1 == '\0') {
    if (param_1 < 6) {
      uVar2 = 2;
    }
    else {
      uVar2 = 5;
    }
    FUN_1048_1d3a(uVar2);
  }
  *(int *)0x1236 = param_1;
  return uVar3;
}



