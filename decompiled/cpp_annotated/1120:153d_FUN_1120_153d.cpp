//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:153d_FUN_1120_153d.c
// Function: 1120:153d_FUN_1120_153d
// Address: 1120:153d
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

/* Function: FUN_1120_153d at 1120:153d */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_153d(byte *param_1)

{
  undefined2 *puVar1;
  long lVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  lVar2 = (long)(int)(*param_1 + 1);
  puVar1 = (undefined2 *)FUN_10a8_03dd(lVar2);
  uVar3 = 0;
  if ((undefined2 *)CONCAT22(in_DX,puVar1) != (undefined2 *)0x0) {
    uVar3 = *(undefined2 *)CONCAT22(in_DX,puVar1);
    FUN_1120_103c((byte *)param_1,param_1._2_2_,uVar3,puVar1[1],lVar2);
  }
  return uVar3;
}



