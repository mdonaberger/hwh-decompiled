//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0d68_FUN_10e0_0d68.c
// Function: 10e0:0d68_FUN_10e0_0d68
// Address: 10e0:0d68
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_0d68 at 10e0:0d68 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0d68(int param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  for (_local_8 = (undefined4 *)
                  CONCAT22(*(undefined2 *)(param_1 * 4 + 0x7594),
                           (undefined4 *)*(undefined2 *)(param_1 * 4 + 0x7592));
      _local_8 != (undefined4 *)0x0; _local_8 = (undefined4 *)*_local_8) {
    *(byte *)((undefined4 *)_local_8 + 0xe) = *(byte *)((undefined4 *)_local_8 + 0xe) | 0x10;
  }
  return;
}



