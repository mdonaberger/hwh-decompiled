//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:0000_FUN_1128_0000.c
// Function: 1128:0000_FUN_1128_0000
// Address: 1128:0000
// Segment: 1128 - Code segment - Additional system functions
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

/* Function: FUN_1128_0000 at 1128:0000 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_0000(void)

{
  undefined4 *puVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
                    /* Segment:    38
                       Offset:     00068400
                       Length:     1674
                       Min Alloc:  1674
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  puVar1 = (undefined4 *)FUN_1120_0d03(10);
  uVar2 = 0;
  if ((undefined4 *)CONCAT22(in_DX,puVar1) != (undefined4 *)0x0) {
    **(undefined2 **)CONCAT22(in_DX,puVar1) = 10;
    uVar2 = 0;
    FUN_1118_0c32(iRam00000000 + 2,uRam00000002,0,0);
  }
  return uVar2;
}



