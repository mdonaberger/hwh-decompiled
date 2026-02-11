//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:0c15_FUN_1020_0c15.c
// Function: 1020:0c15_FUN_1020_0c15
// Address: 1020:0c15
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_0c15 at 1020:0c15 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_0c15(long param_1)

{
  char cVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 == 0) {
    FUN_1098_0e39(*(undefined2 *)0x6316,*(undefined2 *)0x6318,0xfe6);
  }
  else {
    cVar1 = FUN_1118_0ed5(0xfe6);
    if (cVar1 == '\0') {
      FUN_1118_0d34(0xfe6);
    }
    else {
      FUN_1000_480f((undefined2)param_1,param_1._2_2_,0xfe6,unaff_SS);
      // Register variable - x86 register passed by caller
    }
  }
  *(undefined1 *)0xfee = 1;
  return;
}



