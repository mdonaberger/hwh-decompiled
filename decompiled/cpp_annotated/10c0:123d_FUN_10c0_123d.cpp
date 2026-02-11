//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c0:123d_FUN_10c0_123d.c
// Function: 10c0:123d_FUN_10c0_123d
// Address: 10c0:123d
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

/* Function: FUN_10c0_123d at 10c0:123d */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c0_123d(undefined2 param_1,int param_2)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  int local_c;
  int *piStack_a;
  
  FUN_1000_41cb();
  piStack_a = (int *)param_1;
  local_c = 0x1000;
  iVar2 = FUN_1098_04c9();
  if (iVar2 < 9) {
    piStack_a = (int *)((char *)s_Assert_Failed__Line__d_in__s___s_1150_1268 + 2);
    // String constant reference
    iVar3 = FUN_1098_0499();
    if (iVar3 != iVar2) goto LAB_10c0_128c;
  }
  piStack_a = (int *)((char *)s_Assert_Failed__Line__d_in__s___s_1150_1268 + 0xb);
  // String constant reference
  piStack_a = (int *)FUN_1098_047d();
  local_c = *(int *)((int)*(undefined4 *)0x6350 + 8);
  cVar1 = FUN_10c0_11aa();
  if (cVar1 != '\0') {
    return 0;
  }
LAB_10c0_128c:
  piStack_a = (int *)*(undefined2 *)((int)*(undefined4 *)0x6350 + 6);
  local_c = iVar2;
  FUN_1098_03ad(0);
  piStack_a = &local_c;
  local_c = param_2;
  FUN_1098_0e39();
  piStack_a = (int *)*(undefined2 *)((int)*(undefined4 *)0x6350 + 6);
  local_c = iVar2;
  FUN_1000_4831();
  FUN_10c0_101e();
  return 1;
}



