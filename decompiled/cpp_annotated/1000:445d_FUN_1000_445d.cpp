//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:445d_FUN_1000_445d.c
// Function: 1000:445d_FUN_1000_445d
// Address: 1000:445d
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

/* Function: FUN_1000_445d at 1000:445d */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_445d(void)

{
  int iVar1;
  int unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_ES;
  // Register variable - x86 register passed by caller
  
  if (unaff_DI != 0) {
    return *(int *)(unaff_DI + -4) + -4;
    // Register variable - x86 register passed by caller
  }
  iVar1 = FUN_1000_4584();
  return iVar1;
}



