//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:074f_FUN_1000_074f.c
// Function: 1000:074f_FUN_1000_074f
// Address: 1000:074f
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Keyboard handler - Processes keyboard input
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

/* Function: FUN_1000_074f at 1000:074f */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_074f(double *param_1,uint param_2)

{
  unkbyte10 in_ST0;
  // Register variable - x86 register passed by caller
  longdouble in_ST1;
  // Register variable - x86 register passed by caller
  
  if ((param_2 & 4) == 0) {
    if ((param_2 & 8) == 0) {
      FUN_1000_01a4(DAT_1150_3f1a,in_ST0,0);
      // Data reference: segment 1150 (Data segment - Global data and strings)
      // Register variable - x86 register passed by caller
      *(float *)param_1 = (float)in_ST1;
    }
    else {
      *(unkbyte10 *)param_1 = in_ST0;
    }
  }
  else {
    FUN_1000_01a4(DAT_1150_3ea6,in_ST0,1);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    // Register variable - x86 register passed by caller
    *param_1 = (double)in_ST1;
  }
  return;
}



