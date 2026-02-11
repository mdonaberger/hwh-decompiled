//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:0b79_FUN_1110_0b79.c
// Function: 1110:0b79_FUN_1110_0b79
// Address: 1110:0b79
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

/* Function: FUN_1110_0b79 at 1110:0b79 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_0b79(undefined4 *param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1128_0f40();
  uVar2 = 0;
  if (CONCAT22(in_DX,uVar1) != 0) {
    uVar2 = uVar1;
    FUN_1088_159b((undefined4 *)param_1 + 1,param_1._2_2_,uVar1);
    *param_1 = *(undefined4 *)((int)*(undefined4 *)0x6350 + 0x10);
  }
  FUN_1088_148b(uVar2);
  return;
}



