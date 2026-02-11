//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1018:1c51_FUN_1018_1c51.c
// Function: 1018:1c51_FUN_1018_1c51
// Address: 1018:1c51
// Segment: 1018 - Unknown segment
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

/* Function: FUN_1018_1c51 at 1018:1c51 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1018_1c51(int param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x55ec >> 0x10);
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)0x55ec + param_1 * 4);
  FUN_1080_065d(*puVar1,puVar1[1]);
  return;
}



