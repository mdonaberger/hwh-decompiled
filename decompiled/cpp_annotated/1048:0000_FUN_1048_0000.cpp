//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1048:0000_FUN_1048_0000.c
// Function: 1048:0000_FUN_1048_0000
// Address: 1048:0000
// Segment: 1048 - Unknown segment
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

/* Function: FUN_1048_0000 at 1048:0000 */

undefined2 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1048_0000(undefined2 *param_1)

{
  undefined2 *puVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
                    /* Segment:    10
                       Offset:     0001b600
                       Length:     1e9c
                       Min Alloc:  1e9c
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 == (undefined2 *)0x0) {
    puVar1 = (undefined2 *)FUN_1000_415e(0x13);
    param_1 = (undefined2 *)CONCAT22(in_DX,puVar1);
    if (puVar1 == (undefined2 *)0x0 && in_DX == 0) goto LAB_1048_006f;
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  puVar1[1] = 0x1048;
  *param_1 = (char *)s_LoadGameButtonImage_1_1150_1424 + 4;
  // String constant reference
  *(undefined4 *)(puVar1 + 2) = 0;
  *(undefined4 *)(puVar1 + 4) = 0;
  *(undefined4 *)(puVar1 + 6) = 0;
  *(undefined1 *)(puVar1 + 8) = 1;
  *(undefined2 *)((int)puVar1 + 0x11) = 0;
LAB_1048_006f:
  return (undefined2 *)param_1;
}



