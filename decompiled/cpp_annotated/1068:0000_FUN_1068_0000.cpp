//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:0000_FUN_1068_0000.c
// Function: 1068:0000_FUN_1068_0000
// Address: 1068:0000
// Segment: 1068 - Unknown segment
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

/* Function: FUN_1068_0000 at 1068:0000 */

undefined2 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_0000(undefined2 *param_1)

{
  undefined2 *puVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
                    /* Segment:    14
                       Offset:     0002a200
                       Length:     6690
                       Min Alloc:  6690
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
    puVar1 = (undefined2 *)FUN_1000_415e(0x47);
    param_1 = (undefined2 *)CONCAT22(in_DX,puVar1);
    if (puVar1 == (undefined2 *)0x0 && in_DX == 0) goto LAB_1068_00ec;
  }
  FUN_1030_007a((undefined2 *)param_1,param_1._2_2_);
  ((undefined2 *)param_1)[1] = 0x1068;
  *param_1 = 0x668c;
  *(undefined4 *)((undefined2 *)param_1 + 10) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 8) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 6) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 4) = 0;
  *(undefined1 *)((undefined2 *)param_1 + 0xc) = 0;
  *(undefined4 *)((int)(undefined2 *)param_1 + 0x19) = 0;
  *(undefined4 *)((int)(undefined2 *)param_1 + 0x43) = 0;
  *(undefined4 *)((int)(undefined2 *)param_1 + 0x1d) = 0;
  *(undefined4 *)((int)(undefined2 *)param_1 + 0x21) = 0;
  *(undefined4 *)((int)(undefined2 *)param_1 + 0x29) = 0;
  *(undefined4 *)((int)(undefined2 *)param_1 + 0x25) = 0;
  *(undefined4 *)((int)(undefined2 *)param_1 + 0x2d) = 0;
  *(undefined4 *)((int)(undefined2 *)param_1 + 0x31) = 0;
  *(undefined1 *)((int)(undefined2 *)param_1 + 0x3d) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 0x1f) = 0;
  *(undefined1 *)((undefined2 *)param_1 + 0x21) = 0;
LAB_1068_00ec:
  *(long *)0x10 = *(long *)0x10 + 1;
  return (undefined2 *)param_1;
}



