//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:0a51_FUN_10f0_0a51.c
// Function: 10f0:0a51_FUN_10f0_0a51
// Address: 10f0:0a51
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_0a51 at 10f0:0a51 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_0a51(long param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  while (*(long *)0x2b3c < param_1) {
    if ((0x100000 < param_1) || (FUN_10f0_09f0(param_1), *(long *)0x2b3c < 0x10000a89)) {
      return 0xffff;
    }
  }
  while( true ) {
    while (*(char *)0x2b50 == '\0') {
      if (*(long *)0x2b4c + param_1 <= *(long *)0x2b3c) goto LAB_10f0_0b01;
      *(undefined4 *)0x2b4c = 0;
      *(undefined1 *)0x2b50 = 1;
    }
    if (*(long *)0x2b4c + param_1 <= *(long *)0x2b48) break;
    if ((*(long *)0x2b3c < *(long *)0x2b4c + param_1) && (param_1 <= *(long *)0x2b48)) {
      FUN_10f0_080c();
    }
    else {
      FUN_10f0_07c8();
    }
  }
LAB_10f0_0b01:
  uVar1 = (undefined2)*(undefined4 *)0x2b4c;
  *(long *)0x2b4c = *(long *)0x2b4c + param_1;
  if (*(long *)0x2b3c < *(long *)0x2b4c) {
    uVar1 = unaff_SS;
    FUN_1050_19ba((char *)s_gImageBufNext_>_gImageBufSize_1150_2cb6);
  }
  return uVar1;
}



