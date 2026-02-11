//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:0098_FUN_1120_0098.c
// Function: 1120:0098_FUN_1120_0098
// Address: 1120:0098
// Segment: 1120 - Code segment - Additional system functions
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

/* Function: FUN_1120_0098 at 1120:0098 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_0098(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = *(undefined4 *)0x8dac;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(undefined4 *)(iVar2 + 0xc) = uVar1;
  *(undefined2 *)(iVar2 + 10) = unaff_SS;
  *(undefined2 *)(iVar2 + 8) = 0x8da0;
  *(undefined4 *)((int)uVar1 + 8) = param_1;
  *(undefined4 *)0x8dac = param_1;
  return;
}



