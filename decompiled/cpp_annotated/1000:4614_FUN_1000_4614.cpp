//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4614_FUN_1000_4614.c
// Function: 1000:4614_FUN_1000_4614
// Address: 1000:4614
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

/* Function: FUN_1000_4614 at 1000:4614 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4614(int param_1,int param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 unaff_DI;
  // Register variable - x86 register passed by caller
  
  uVar1 = DAT_1150_0045;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  if (param_1 == 0 && param_2 == 0) {
    unaff_DI = 0;
  }
  else {
    DAT_1150_0045 = param_3;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    FUN_1000_4263();
  }
  DAT_1150_0045 = uVar1;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return unaff_DI;
  // Register variable - x86 register passed by caller
}



