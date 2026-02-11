//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f8:0021_FUN_10f8_0021.c
// Function: 10f8:0021_FUN_10f8_0021
// Address: 10f8:0021
// Segment: 10f8 - Unknown segment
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

/* Function: FUN_10f8_0021 at 10f8:0021 */

undefined4 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f8_0021(int param_1)

{
  undefined2 uVar1;
  undefined4 *puVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_10f8_0000(param_1);
  puVar2 = (undefined4 *)FUN_10a8_04ae(uVar1,in_DX);
  *(int *)((int)*(undefined4 *)CONCAT22(in_DX,puVar2) + 2) = param_1;
  uVar1 = (undefined2)((ulong)*(undefined4 *)CONCAT22(in_DX,puVar2) >> 0x10);
  iVar3 = (int)*(undefined4 *)CONCAT22(in_DX,puVar2) + param_1 * 4;
  *(undefined2 *)(iVar3 + 6) = 0xffff;
  *(undefined2 *)(iVar3 + 4) = 0xffff;
  return puVar2;
}



