//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:06f9_FUN_1098_06f9.c
// Function: 1098:06f9_FUN_1098_06f9
// Address: 1098:06f9
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_06f9 at 1098:06f9 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_06f9(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(int *)(iVar2 + 4) = param_2;
  if ((*(int *)(iVar2 + 2) == 0) || (param_2 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = SELECTOBJECT(0x1000,param_2);
  }
  *(undefined2 *)(iVar2 + 0x16) = uVar1;
  return;
}



