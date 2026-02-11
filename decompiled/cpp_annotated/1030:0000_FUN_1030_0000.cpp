//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:0000_FUN_1030_0000.c
// Function: 1030:0000_FUN_1030_0000
// Address: 1030:0000
// Segment: 1030 - Code segment - Additional application functions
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

/* Function: FUN_1030_0000 at 1030:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1030_0000(undefined4 *param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 *puVar3;
  
                    /* Segment:    7
                       Offset:     00013200
                       Length:     201b
                       Min Alloc:  201b
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)((undefined4 *)param_1)[1];
  ((undefined4 *)param_1)[1] = 0;
  while (puVar3 != (undefined4 *)0x0) {
    uVar2 = (undefined2)((ulong)puVar3 >> 0x10);
    *(undefined4 *)((int)(undefined4 *)puVar3 + 0x1b) = 0;
    *(undefined4 *)((int)(undefined4 *)puVar3 + 0x17) = 0;
    puVar1 = (undefined2 *)((int)*param_1 + 0x1c);
    (*(code *)*puVar1)(0x1000);
    puVar3 = param_1;
  }
  return;
}



