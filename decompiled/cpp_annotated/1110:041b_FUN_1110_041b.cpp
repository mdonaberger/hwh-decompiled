//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:041b_FUN_1110_041b.c
// Function: 1110:041b_FUN_1110_041b
// Address: 1110:041b
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Menu creation - Creates application menus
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

/* Function: FUN_1110_041b at 1110:041b */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_041b(void)

{
  uint uVar1;
  uint uVar2;
  byte extraout_AH;
  ulong uVar3;
  uint uVar4;
  long in_EDX;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb();
  uVar4 = 0;
  uVar1 = FUN_10c0_0afc();
  uVar2 = 0;
  if (uVar1 == 0) {
    uVar1 = FUN_1000_3d10();
    uVar4 = (uint)in_EDX;
    uVar2 = uVar1;
  }
  uVar3 = (ulong)uVar1;
  if (CONCAT22(uVar4,uVar2) != 0) {
    uVar2 = GETFREESPACE();
    uVar3 = (ulong)uVar2 | in_EDX << 0x10;
    if (uVar3 < (ulong)uVar4 << 0x10) {
      FUN_1110_0000();
      return (uint)extraout_AH << 8;
    }
  }
  return (int)CONCAT31((int3)(uVar3 >> 8),1);
}



