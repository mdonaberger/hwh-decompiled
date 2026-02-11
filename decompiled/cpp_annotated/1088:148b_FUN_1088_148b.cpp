//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1088:148b_FUN_1088_148b.c
// Function: 1088:148b_FUN_1088_148b
// Address: 1088:148b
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

/* Function: FUN_1088_148b at 1088:148b */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1088_148b(long param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 != *(long *)0x634c) {
    *(long *)0x634c = param_1;
    if (*(long *)0x634c == 0) {
      *(undefined4 *)0x6350 = *(undefined4 *)0x6354;
    }
    else {
      uVar1 = FUN_1128_0fdb(*(undefined2 *)0x634c);
      if (CONCAT22(in_DX,uVar1) != 0) {
        *(long *)0x6350 = CONCAT22(in_DX,uVar1);
      }
    }
  }
  return;
}



