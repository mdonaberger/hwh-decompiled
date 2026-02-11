//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:187d_FUN_1110_187d.c
// Function: 1110:187d_FUN_1110_187d
// Address: 1110:187d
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

/* Function: FUN_1110_187d at 1110:187d */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_187d(long param_1,long param_2,long param_3)

{
  long lVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  lVar1 = *(long *)0x3786;
  *(long *)0x3786 = param_1;
  *(long *)0x378a = *(long *)0x378a + (param_1 - lVar1) * param_2;
  lVar1 = *(long *)0x378a;
  *(long *)0x3782 = *(long *)0x3782 + lVar1 / param_3;
  *(long *)0x378a = *(long *)0x378a - (lVar1 / param_3) * param_3;
  return *(undefined2 *)0x3782;
}



