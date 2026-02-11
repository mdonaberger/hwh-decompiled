//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:020e_FUN_1020_020e.c
// Function: 1020:020e_FUN_1020_020e
// Address: 1020:020e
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

/* Function: FUN_1020_020e at 1020:020e */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_020e(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  FUN_10f0_3e52(*param_1,puVar1[1],*(undefined4 *)(puVar1 + 2),param_2,param_3);
  if (*(char *)(puVar1 + 4) != '\0') {
    FUN_1118_0de0(param_2,param_3,(int)puVar1 + 9,uVar2,param_2,param_3);
  }
  return;
}



