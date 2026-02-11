//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:0843_FUN_10d0_0843.c
// Function: 10d0:0843_FUN_10d0_0843
// Address: 10d0:0843
// Segment: 10d0 - Code segment - Additional application functions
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

/* Function: FUN_10d0_0843 at 10d0:0843 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_0843(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(char *)(iVar1 + 0x12) == '\0') {
    *(int *)(iVar1 + 0x19) = param_2;
    *(int *)(iVar1 + 0x15) = param_2;
    *(int *)(iVar1 + 0x17) = param_3;
    *(int *)(iVar1 + 0x13) = param_3;
    *(undefined1 *)(iVar1 + 0x12) = 1;
  }
  else {
    if (param_2 < *(int *)(iVar1 + 0x15)) {
      *(int *)(iVar1 + 0x15) = param_2;
    }
    if (*(int *)(iVar1 + 0x19) < param_2) {
      *(int *)(iVar1 + 0x19) = param_2;
    }
    if (param_3 < *(int *)(iVar1 + 0x13)) {
      *(int *)(iVar1 + 0x13) = param_3;
    }
    if (*(int *)(iVar1 + 0x17) < param_3) {
      *(int *)(iVar1 + 0x17) = param_3;
    }
  }
  return;
}



