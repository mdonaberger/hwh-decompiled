//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1070:0a0e_FUN_1070_0a0e.c
// Function: 1070:0a0e_FUN_1070_0a0e
// Address: 1070:0a0e
// Segment: 1070 - Code segment - Additional application functions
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

/* Function: FUN_1070_0a0e at 1070:0a0e */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1070_0a0e(undefined4 *param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 in_stack_0000002a;
  undefined2 in_stack_0000002c;
  undefined2 in_stack_0000002e;
  undefined2 in_stack_00000030;
  undefined2 in_stack_00000032;
  undefined2 in_stack_00000034;
  undefined4 in_stack_00000036;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1000_4831(in_stack_0000002a,in_stack_0000002c,in_stack_0000002e,in_stack_00000030,
                in_stack_00000032,in_stack_00000034,in_stack_00000036);
  puVar1 = (undefined2 *)((int)*param_1 + 0x14);
  (*(code *)*puVar1)(0x1000,(undefined4 *)param_1,param_1._2_2_);
  return;
}



