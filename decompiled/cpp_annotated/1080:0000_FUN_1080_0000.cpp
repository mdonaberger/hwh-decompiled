//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:0000_FUN_1080_0000.c
// Function: 1080:0000_FUN_1080_0000
// Address: 1080:0000
// Segment: 1080 - Code segment - Additional application functions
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

/* Function: FUN_1080_0000 at 1080:0000 */

undefined1 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_0000(undefined4 param_1)

{
  undefined2 *puVar1;
  undefined1 uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
                    /* Segment:    17
                       Offset:     00035800
                       Length:     1d32
                       Min Alloc:  1d32
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = 1;
  if (*(long *)((int)param_1 + 0xc) != 0) {
    puVar1 = (undefined2 *)((int)param_1 + 0xc);
    uVar2 = (*(code *)*puVar1)();
  }
  return uVar2;
}



