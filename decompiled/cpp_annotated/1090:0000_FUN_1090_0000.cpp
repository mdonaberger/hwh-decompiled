//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1090:0000_FUN_1090_0000.c
// Function: 1090:0000_FUN_1090_0000
// Address: 1090:0000
// Segment: 1090 - Code segment - Additional application functions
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

/* Function: FUN_1090_0000 at 1090:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1090_0000(undefined1 *param_1,undefined2 param_2,undefined2 param_3)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
                    /* Segment:    19
                       Offset:     00039e00
                       Length:     1a8b
                       Min Alloc:  1a8b
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1098_0f54((undefined1 *)param_1 + 1,param_1._2_2_);
  *param_1 = 1;
  FUN_1098_0f74(param_2,param_3);
  return;
}



