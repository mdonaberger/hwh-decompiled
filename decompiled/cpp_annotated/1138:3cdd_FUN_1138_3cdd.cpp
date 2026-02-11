//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:3cdd_FUN_1138_3cdd.c
// Function: 1138:3cdd_FUN_1138_3cdd
// Address: 1138:3cdd
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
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

/* Function: FUN_1138_3cdd at 1138:3cdd */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_3cdd(void)

{
  undefined2 uVar1;
  undefined2 in_AX;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 *puVar3;
  int in_BX;
  // Register variable - x86 register passed by caller
  undefined2 *puVar4;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  puVar4 = (undefined2 *)(*(int *)(in_BX + 4) + unaff_BP);
  puVar4[3] = in_BX;
  puVar4[4] = in_AX;
  puVar4[5] = &stack0x0004;
  uVar2 = FUN_1000_011b();
  puVar4[7] = uVar2;
  puVar4[8] = unaff_SI;
  puVar4[1] = (char *)s_PlayMoviSndBufferWin_flag____d__l_1150_282d + 0xc;
  // String constant reference
  puVar4[2] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
  // String constant reference
  puVar4[6] = 0;
  puVar4[9] = 0;
  puVar3 = (undefined2 *)FUN_1138_3cb6();
  uVar2 = puVar3[1];
  puVar4[0xd] = *puVar3;
  puVar4[0xe] = uVar2;
  puVar3 = (undefined2 *)FUN_1138_3cc9();
  uVar1 = *puVar3;
  *puVar3 = puVar4;
  *puVar4 = uVar1;
  return;
}



