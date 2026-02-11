//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:02bd_FUN_10e0_02bd.c
// Function: 10e0:02bd_FUN_10e0_02bd
// Address: 10e0:02bd
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_02bd at 10e0:02bd */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_02bd(undefined4 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar4 = *(undefined2 *)0x2024;
  iVar2 = (int)((ulong)param_1 >> 0x10);
  uVar3 = (undefined2)param_1;
  iVar1 = 0x20;
  WAVEOUTUNPREPAREHEADER(0x1000,0x20,uVar3,iVar2);
  *(int *)0x201c = *(int *)0x201c + -1;
  *(int *)(iVar2 + 8) = *(int *)(iVar2 + 8) + 1;
  *(undefined2 *)(iVar1 + 0x24) = 0;
  return;
}



