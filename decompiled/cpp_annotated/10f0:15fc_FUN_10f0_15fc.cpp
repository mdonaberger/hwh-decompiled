//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:15fc_FUN_10f0_15fc.c
// Function: 10f0:15fc_FUN_10f0_15fc
// Address: 10f0:15fc
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_15fc at 10f0:15fc */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10f0_15fc(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined4 param_6,undefined2 param_7,undefined2 param_8)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  _local_8 = CONCAT22(param_8,param_7);
  FUN_10f0_14fb((undefined2)param_1,param_1._2_2_,param_2,_local_8,param_3,param_4,param_5,param_6);
  return;
}



