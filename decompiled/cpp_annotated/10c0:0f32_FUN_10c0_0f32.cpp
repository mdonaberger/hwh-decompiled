//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c0:0f32_FUN_10c0_0f32.c
// Function: 10c0:0f32_FUN_10c0_0f32
// Address: 10c0:0f32
// Segment: 10c0 - Code segment - Additional application functions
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

/* Function: FUN_10c0_0f32 at 10c0:0f32 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c0_0f32(void)

{
  int iVar1;
  undefined2 uVar2;
  int in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *(undefined2 *)0x7562 = 0x10c0;
  *(undefined2 *)0x7560 = 0xfde;
  FUN_1120_0419(*(undefined2 *)0x7560,*(undefined2 *)0x7562);
  FUN_10a0_0f5a();
  iVar1 = FUN_10b0_0bc6();
  if (iVar1 == 0 && in_DX == 0) {
    FUN_10a8_0e38((char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc);
    // String constant reference
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_1110_0974();
  }
  FUN_10c0_0f96(1);
  return uVar2;
}



