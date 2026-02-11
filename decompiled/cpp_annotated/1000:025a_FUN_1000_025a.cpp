//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:025a_FUN_1000_025a.c
// Function: 1000:025a_FUN_1000_025a
// Address: 1000:025a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   String manipulation - Possibly string copy or comparison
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

/* Function: FUN_1000_025a at 1000:025a */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_025a(void)

{
  uint in_CX;
  // Register variable - x86 register passed by caller
  byte in_DL;
  // Register variable - x86 register passed by caller
  uint in_BX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_ES;
  // Register variable - x86 register passed by caller
  
  if ((in_DL & 0x5f) == 0x47) {
    do {
      if (*(char *)(in_BX - 1) != '0') {
        return;
      }
      in_BX = in_BX - 1;
    } while (in_CX < in_BX);
    // Register variable - x86 register passed by caller
  }
  return;
}



