//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:2bdf_FUN_10e0_2bdf.c
// Function: 10e0:2bdf_FUN_10e0_2bdf
// Address: 10e0:2bdf
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_2bdf at 10e0:2bdf */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10e0_2bdf(undefined2 param_1,undefined1 param_2,undefined2 param_3,undefined2 param_4,
             int param_5,char param_6)

{
  int in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char local_9;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(int *)0x2022 != 0) {
    return;
  }
  if (param_5 < 1) {
    local_9 = '\x10';
    param_5 = FUN_10e0_2b6d(param_5,0);
  }
  else {
    local_9 = param_6 == '\0';
    in_DX = param_5 >> 0xf;
  }
  if (CONCAT22(in_DX,param_5) != 0) {
    if (local_9 == '\0') {
      FUN_10e0_0db1((char)param_5,in_DX);
      // Register variable - x86 register passed by caller
    }
    FUN_10e0_2c76(0xffff,param_1,param_4,CONCAT22(in_DX,param_3),param_2);
    // Register variable - x86 register passed by caller
  }
  return;
}



