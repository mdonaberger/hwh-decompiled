//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:084a_FUN_1030_084a.c
// Function: 1030:084a_FUN_1030_084a
// Address: 1030:084a
// Segment: 1030 - Code segment - Additional application functions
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

/* Function: FUN_1030_084a at 1030:084a */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1030_084a(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  *(undefined4 *)(iVar2 + 8) = *(undefined4 *)(iVar1 + 8);
  if (*(long *)(iVar1 + 8) != 0) {
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar1 + 8) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar1 + 8);
    *(undefined2 *)(iVar3 + 0xe) = uVar5;
    *(int *)(iVar3 + 0xc) = iVar2;
  }
  *(undefined4 *)(iVar2 + 0xc) = param_1;
  *(undefined4 *)(iVar1 + 8) = param_2;
  return;
}



