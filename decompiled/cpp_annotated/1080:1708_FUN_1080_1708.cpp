//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:1708_FUN_1080_1708.c
// Function: 1080:1708_FUN_1080_1708
// Address: 1080:1708
// Segment: 1080 - Code segment - Additional application functions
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

/* Function: FUN_1080_1708 at 1080:1708 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_1708(int param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(char *)(param_1 * 7 + 0x628b) != '\0') {
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(param_1 * 7 + 0x6286) + 0x60);
    (*(code *)*puVar1)(0x1000,*(undefined2 *)(param_1 * 7 + 0x6286),
                       *(undefined2 *)(param_1 * 7 + 0x6288));
    *(undefined1 *)(param_1 * 7 + 0x628b) = 0;
    FUN_1080_1117(param_1,0xffff);
  }
  return;
}



