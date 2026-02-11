//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:017a_FUN_10a0_017a.c
// Function: 10a0:017a_FUN_10a0_017a
// Address: 10a0:017a
// Segment: 10a0 - Code segment - Additional application functions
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

/* Function: FUN_10a0_017a at 10a0:017a */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_017a(undefined2 param_1,undefined2 param_2)

{
  char cVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  cVar1 = FUN_1118_0ed5(0x6c58);
  if (cVar1 == '\0') {
    FUN_1118_0d34(0x6c58);
  }
  else {
    FUN_1000_480f(param_1,param_2,0x6c58,unaff_SS);
    // Register variable - x86 register passed by caller
  }
  return;
}



