//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:211d_FUN_1020_211d.c
// Function: 1020:211d_FUN_1020_211d
// Address: 1020:211d
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_211d at 1020:211d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_211d(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 *local_c;
  undefined4 *puVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(long *)0x5648 != 0) {
    puVar1 = (undefined4 *)*(undefined4 *)0x5648;
    do {
      local_c = (undefined4 *)*puVar1;
      if (*(char *)((int)(undefined4 *)puVar1 + 0x2d) != '\0') {
        local_c = (undefined4 *)0x1000215e;
        FUN_1020_206c((undefined4 *)puVar1);
      }
      puVar1 = local_c;
    } while (local_c != (undefined4 *)*(long *)0x5648);
  }
  return;
}



