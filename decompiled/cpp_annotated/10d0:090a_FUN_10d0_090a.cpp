//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:090a_FUN_10d0_090a.c
// Function: 10d0:090a_FUN_10d0_090a
// Address: 10d0:090a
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

/* Function: FUN_10d0_090a at 10d0:090a */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_090a(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)(iVar2 + 8);
  *(undefined2 *)(iVar2 + 0xe) = *(undefined2 *)(iVar2 + 10);
  *(int *)(iVar2 + 0xc) = iVar1 + 10;
  *(undefined2 *)(iVar2 + 0x10) = 0x7fff;
  FUN_10d0_0806(iVar2,uVar3);
  return;
}



