//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:1400_FUN_1110_1400.c
// Function: 1110:1400_FUN_1110_1400
// Address: 1110:1400
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1110_1400 at 1110:1400 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_1400(undefined2 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *(undefined1 *)0x8c54 = 1;
  if (*(char *)0x8c56 == '\0') {
    *(undefined1 *)0x8c55 = 1;
    SETCAPTURE(0x1000,param_1);
    *(undefined1 *)0x8c56 = 1;
    return 1;
  }
  return 0;
}



