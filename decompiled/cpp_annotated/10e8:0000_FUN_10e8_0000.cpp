//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e8:0000_FUN_10e8_0000.c
// Function: 10e8:0000_FUN_10e8_0000
// Address: 10e8:0000
// Segment: 10e8 - Unknown segment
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

/* Function: FUN_10e8_0000 at 10e8:0000 */

int * __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e8_0000(int param_1)

{
  int *piVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
                    /* Segment:    30
                       Offset:     00052a00
                       Length:     0993
                       Min Alloc:  0993
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  piVar1 = (int *)FUN_10a8_060b(param_1 * 4 + 6,0);
  if ((int *)CONCAT22(in_DX,piVar1) != (int *)0x0) {
    *(int *)CONCAT22(in_DX,piVar1) = param_1;
  }
  return piVar1;
}



