//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:007a_FUN_1030_007a.c
// Function: 1030:007a_FUN_1030_007a
// Address: 1030:007a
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

/* Function: FUN_1030_007a at 1030:007a */

undefined2 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1030_007a(undefined2 *param_1)

{
  undefined2 *puVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 == (undefined2 *)0x0) {
    puVar1 = (undefined2 *)FUN_1000_415e(8);
    param_1 = (undefined2 *)CONCAT22(in_DX,puVar1);
    if (puVar1 == (undefined2 *)0x0 && in_DX == 0) goto LAB_1030_00c0;
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  ((undefined2 *)param_1)[1] = 0x1030;
  *param_1 = 0x1fd5;
  *(undefined4 *)((undefined2 *)param_1 + 2) = 0;
LAB_1030_00c0:
  *(long *)0x10 = *(long *)0x10 + 1;
  return (undefined2 *)param_1;
}



