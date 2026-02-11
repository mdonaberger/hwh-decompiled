//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:08c3_FUN_10f0_08c3.c
// Function: 10f0:08c3_FUN_10f0_08c3
// Address: 10f0:08c3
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

/* Function: FUN_10f0_08c3 at 10f0:08c3 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_08c3(ulong param_1)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  long in_EDX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((long)param_1 < *(long *)0x2b3c) {
    while ((*(char *)0x2b50 != '\0' || ((long)param_1 < *(long *)0x2b4c))) {
      FUN_10f0_07c8();
    }
  }
  uVar3 = (undefined2)in_EDX;
  if (*(long *)0x2b38 == 0) {
    uVar1 = FUN_10a8_03dd(param_1);
    *(undefined2 *)0x2b3a = uVar3;
    *(undefined2 *)0x2b38 = uVar1;
  }
  else {
    FUN_1120_0fe6(*(undefined2 *)0x2b38,*(undefined2 *)0x2b3a);
    FUN_1120_0e6c(*(undefined2 *)0x2b38,*(undefined2 *)0x2b3a,param_1);
    if (0 < *(long *)0x2b44) {
      FUN_1120_0fd1(*(undefined2 *)0x2b38,*(undefined2 *)0x2b3a);
    }
    uVar2 = FUN_1120_0e33(*(undefined2 *)0x2b38,*(undefined2 *)0x2b3a);
    param_1 = (ulong)uVar2 | in_EDX << 0x10;
  }
  if (*(long *)0x2b38 == 0) {
    *(undefined4 *)0x2b3c = 0;
  }
  else {
    *(ulong *)0x2b3c = param_1;
  }
  return *(undefined2 *)0x2b3c;
}



