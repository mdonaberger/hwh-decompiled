//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1058:002b_FUN_1058_002b.c
// Function: 1058:002b_FUN_1058_002b
// Address: 1058:002b
// Segment: 1058 - Unknown segment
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

/* Function: FUN_1058_002b at 1058:002b */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1058_002b(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (((char *)s_ScanRgnRects_1150_1304)[0xe] != '\0') {
  // String constant reference
    FUN_1080_0127();
    ((char *)s_ScanRgnRects_1150_1304)[0xe] = '\0';
    // String constant reference
    ((char *)s_ScanRgnRects_1150_1304)[0xf] = '\0';
    // String constant reference
  }
  return;
}



