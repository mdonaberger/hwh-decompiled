//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:1e95_FUN_1030_1e95.c
// Function: 1030:1e95_FUN_1030_1e95
// Address: 1030:1e95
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

/* Function: FUN_1030_1e95 at 1030:1e95 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1030_1e95(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(long *)(iVar1 + 0x44) != 0) {
    FUN_1030_1ee7(iVar1,uVar2);
  }
  *(undefined4 *)(iVar1 + 0x44) = param_2;
  *(undefined4 *)(iVar1 + 0x48) = param_3;
  *(undefined4 *)(iVar1 + 0x4c) = param_4;
  return;
}



