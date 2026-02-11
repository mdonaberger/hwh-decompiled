//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:01b0_FUN_1020_01b0.c
// Function: 1020:01b0_FUN_1020_01b0
// Address: 1020:01b0
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_01b0 at 1020:01b0 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_01b0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  FUN_10f0_3e52(*(undefined2 *)(iVar1 + 0x14),*(undefined2 *)(iVar1 + 0x16),
                *(undefined4 *)(iVar1 + 0x18),param_2,param_3);
  if (*(char *)(iVar1 + 0x2c) != '\0') {
    FUN_1118_0de0(param_2,param_3,iVar1 + 0x24,uVar2,param_2,param_3);
  }
  return;
}



