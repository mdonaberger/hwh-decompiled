//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1018:1b5d_FUN_1018_1b5d.c
// Function: 1018:1b5d_FUN_1018_1b5d
// Address: 1018:1b5d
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

/* Function: FUN_1018_1b5d at 1018:1b5d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1018_1b5d(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *(undefined1 *)0x62e9 = 1;
  uVar1 = FUN_10f8_0021(9);
  *(undefined2 *)0x55f2 = in_DX;
  *(undefined2 *)0x55f0 = uVar1;
  uVar1 = FUN_10f8_0021(0xf);
  *(undefined2 *)0x55ee = in_DX;
  *(undefined2 *)0x55ec = uVar1;
  return;
}



