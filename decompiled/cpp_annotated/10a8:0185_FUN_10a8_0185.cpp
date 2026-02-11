//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:0185_FUN_10a8_0185.c
// Function: 10a8:0185_FUN_10a8_0185
// Address: 10a8:0185
// Segment: 10a8 - Unknown segment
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

/* Function: FUN_10a8_0185 at 10a8:0185 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_0185(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  for (iVar2 = 0; iVar2 < *(int *)0x18d0; iVar2 = iVar2 + 1) {
    iVar1 = FUN_1000_153a(iVar2 * 0x100 + 0x6c68);
    if (iVar1 == 0) {
      return iVar2 + 8;
    }
  }
  if (*(int *)0x18d0 < 5) {
    FUN_1000_156c(*(int *)0x18d0 * 0x100 + 0x6c68);
    iVar2 = *(int *)0x18d0;
    *(int *)0x18d0 = *(int *)0x18d0 + 1;
    return iVar2 + 8;
  }
  iVar2 = FUN_1000_153a(param_1,param_2,0x18da);
  if (iVar2 == 0) {
    return 2;
  }
  return 0;
}



