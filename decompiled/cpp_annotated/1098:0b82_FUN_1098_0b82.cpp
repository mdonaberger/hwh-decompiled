//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:0b82_FUN_1098_0b82.c
// Function: 1098:0b82_FUN_1098_0b82
// Address: 1098:0b82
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

/* Function: FUN_1098_0b82 at 1098:0b82 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_0b82(void)

{
  char cVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 in_stack_0000000c;
  undefined2 in_stack_0000000e;
  undefined2 in_stack_00000010;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = FUN_1098_0a3c();
  uVar3 = 0;
  if (CONCAT22(in_DX,uVar2) != 0) {
    uVar3 = in_stack_00000010;
    cVar1 = FUN_1098_0846(in_stack_00000010,in_stack_0000000c,&stack0x0004);
    if (cVar1 == '\0') {
      FUN_1098_0be7(uVar3);
      uVar3 = 0;
    }
  }
  return uVar3;
}



