//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:0000_FUN_1138_0000.c
// Function: 1138:0000_FUN_1138_0000
// Address: 1138:0000
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Runtime initialization - Initializes runtime environment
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

/* Function: FUN_1138_0000 at 1138:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_0000(void)

{
  undefined2 in_AX;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  int in_BX;
  // Register variable - x86 register passed by caller
  undefined2 *puVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
                    /* Segment:    40
                       Offset:     0006ae00
                       Length:     3d64
                       Min Alloc:  3d64
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  puVar2 = (undefined2 *)(*(int *)(in_BX + 4) + unaff_BP);
  puVar2[3] = in_BX;
  puVar2[4] = in_AX;
  puVar2[5] = &stack0x0004;
  uVar1 = FUN_1000_011b();
  puVar2[7] = uVar1;
  puVar2[8] = unaff_SI;
  puVar2[1] = (char *)s_PlayMoviSndBufferWin_flag____d__l_1150_282d + 0xc;
  // String constant reference
  puVar2[2] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
  // String constant reference
  puVar2[6] = 0;
  puVar2[9] = 0;
  puVar2[0xd] = *(undefined2 *)0x10;
  puVar2[0xe] = *(undefined2 *)0x12;
  *puVar2 = *(undefined2 *)0x14;
  *(undefined2 *)0x14 = puVar2;
  return;
}



