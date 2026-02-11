//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:0ed2_FUN_1030_0ed2.c
// Function: 1030:0ed2_FUN_1030_0ed2
// Address: 1030:0ed2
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

/* Function: FUN_1030_0ed2 at 1030:0ed2 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1030_0ed2(undefined4 param_1)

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
  if (*(long *)(iVar2 + 0x12) == 0) {
    return 0;
  }
  iVar1 = FUN_1068_138a(*(undefined2 *)(iVar2 + 0x12),*(undefined2 *)(iVar2 + 0x14));
  return iVar1 + *(int *)(iVar2 + 0x16);
}



