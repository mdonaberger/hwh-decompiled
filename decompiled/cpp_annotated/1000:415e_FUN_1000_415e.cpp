//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:415e_FUN_1000_415e.c
// Function: 1000:415e_FUN_1000_415e
// Address: 1000:415e
// Segment: 1000 - Main code segment - Core application logic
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

/* Function: FUN_1000_415e at 1000:415e */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_415e(int param_1)

{
  int iVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  int extraout_DX;
  
  if (param_1 == 0) {
    param_1 = 1;
  }
  while ((iVar1 = FUN_1000_4598(param_1), iVar1 == 0 && in_DX == 0 &&
         (DAT_1150_8e2c != (code *)0x0 || DAT_1150_8e2e != 0))) {
         // Data reference: segment 1150 (Data segment - Global data and strings)
    FUN_1000_4134();
    (*DAT_1150_8e2c)();
    // Data reference: segment 1150 (Data segment - Global data and strings)
    in_DX = extraout_DX;
  }
  return iVar1;
}



