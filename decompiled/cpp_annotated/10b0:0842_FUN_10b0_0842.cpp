//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:0842_FUN_10b0_0842.c
// Function: 10b0:0842_FUN_10b0_0842
// Address: 10b0:0842
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_0842 at 10b0:0842 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_0842(int *param_1)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*param_1 == 3) {
    FUN_10e0_0cc1();
    FUN_10b0_07b5(0);
    FUN_10e0_0cc1();
    FUN_10b0_080e();
    FUN_10e0_0cc1();
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined4 *)0x193c = *(undefined4 *)((int *)param_1 + 1);
  iVar1 = *(int *)0x193c;
  *(undefined2 *)0x193a = *(undefined2 *)0x193e;
  *(int *)0x1938 = iVar1 + 0x22;
  FUN_10b0_00df(((int *)param_1)[3]);
  FUN_10b0_01ad();
  return;
}



