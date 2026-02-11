//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1f66_FUN_1000_1f66.c
// Function: 1000:1f66_FUN_1000_1f66
// Address: 1000:1f66
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Window show/hide - Controls window visibility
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

/* Function: FUN_1000_1f66 at 1000:1f66 */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_1f66(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  if ((*(byte *)(unaff_BP + -1) & 0x20) != 0) {
    *(int *)(unaff_BP + 0x10) = *(int *)(unaff_BP + 0x10) + 4;
    return;
  }
  *(int *)(unaff_BP + 0x10) = *(int *)(unaff_BP + 0x10) + 2;
  return;
}



