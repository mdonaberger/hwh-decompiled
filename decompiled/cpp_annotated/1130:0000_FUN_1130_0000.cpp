//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1130:0000_FUN_1130_0000.c
// Function: 1130:0000_FUN_1130_0000
// Address: 1130:0000
// Segment: 1130 - Unknown segment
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

/* Function: FUN_1130_0000 at 1130:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1130_0000(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_104 [230];
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined1 *puStack_14;
  
                    /* Segment:    39
                       Offset:     0006a000
                       Length:     0b3f
                       Min Alloc:  0b3f
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb();
  (*(code *)*(undefined2 *)0x8ddc)();
  puStack_14 = local_104;
  uStack_16 = param_4;
  uStack_18 = param_3;
  uStack_1a = 0;
  uStack_1c = 0x1000;
  uStack_1e = 0x3a;
  MESSAGEBOX();
  // Message box - Displays modal dialog with text to user
  return;
}



