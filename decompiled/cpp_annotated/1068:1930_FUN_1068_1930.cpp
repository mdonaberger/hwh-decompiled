//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:1930_FUN_1068_1930.c
// Function: 1068:1930_FUN_1068_1930
// Address: 1068:1930
// Segment: 1068 - Unknown segment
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

/* Function: FUN_1068_1930 at 1068:1930 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_1930(undefined4 param_1,long param_2)

{
  long lVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  lVar1 = *(long *)(iVar2 + 0x29);
  *(long *)(iVar2 + 0x29) = param_2;
  FUN_1068_1818(iVar2,uVar3,*(long *)(iVar2 + 0x21) + (param_2 - lVar1));
  return;
}



