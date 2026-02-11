//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1038:0000_FUN_1038_0000.c
// Function: 1038:0000_FUN_1038_0000
// Address: 1038:0000
// Segment: 1038 - Unknown segment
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

/* Function: FUN_1038_0000 at 1038:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1038_0000(undefined2 *param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  
                    /* Segment:    8
                       Offset:     00015800
                       Length:     1fd7
                       Min Alloc:  1fd7
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *param_1 = 0;
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined4 *)((undefined2 *)param_1 + 1) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 3) = 0;
  return;
}



