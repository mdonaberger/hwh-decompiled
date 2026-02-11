//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1088:188d_FUN_1088_188d.c
// Function: 1088:188d_FUN_1088_188d
// Address: 1088:188d
// Segment: 1088 - Unknown segment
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

/* Function: FUN_1088_188d at 1088:188d */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1088_188d(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1088_12f7((int)param_1,param_1._2_2_,param_2,param_3,param_4);
  uVar1 = FUN_1120_153d(param_5,param_6);
  *(undefined2 *)((int)param_1 + 0xc) = in_DX;
  *(undefined2 *)((int)param_1 + 10) = uVar1;
  FUN_1128_0ffa(*(undefined2 *)((int)param_1 + 0x10),*(undefined2 *)((int)param_1 + 0x12),param_5,
                param_6);
  return;
}



