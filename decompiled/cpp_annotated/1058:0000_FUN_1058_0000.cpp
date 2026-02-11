//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1058:0000_FUN_1058_0000.c
// Function: 1058:0000_FUN_1058_0000
// Address: 1058:0000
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

/* Function: FUN_1058_0000 at 1058:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1058_0000(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
                    /* Segment:    12
                       Offset:     00020200
                       Length:     1a25
                       Min Alloc:  1a25
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(char *)0x1314 != '\0') {
    *(undefined1 *)0x1314 = 0;
    FUN_1080_00f6();
    ((char *)s_ScanRgnRects_1150_1304)[0xf] = '\x01';
    // String constant reference
  }
  return;
}



