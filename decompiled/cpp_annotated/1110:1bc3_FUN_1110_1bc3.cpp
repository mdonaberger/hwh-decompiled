//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:1bc3_FUN_1110_1bc3.c
// Function: 1110:1bc3_FUN_1110_1bc3
// Address: 1110:1bc3
// Segment: 1110 - Secondary code segment - System initialization and window management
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

/* Function: FUN_1110_1bc3 at 1110:1bc3 */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_1bc3(uint param_1)

{
  uint uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = 0x80;
  if ((param_1 & 4) != 0) {
    uVar1 = 0x280;
  }
  if ((param_1 & 8) != 0) {
    uVar1 = uVar1 | 0x800;
  }
  if ((param_1 & 1) != 0) {
    uVar1 = uVar1 & 0xff7f;
  }
  if ((param_1 & 2) != 0) {
    uVar1 = uVar1 | 0x100;
  }
  if ((param_1 & 0x200) != 0) {
    uVar1 = uVar1 | 0x400;
  }
  return uVar1;
}



