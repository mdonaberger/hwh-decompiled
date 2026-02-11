//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:1a9d_FUN_1120_1a9d.c
// Function: 1120:1a9d_FUN_1120_1a9d
// Address: 1120:1a9d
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

/* Function: FUN_1120_1a9d at 1120:1a9d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_1a9d(undefined2 *param_1,undefined1 param_2,undefined1 *param_3)

{
  undefined1 *puVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *param_3 = (char)((uint)*param_1 >> 8);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  puVar1 = (undefined1 *)param_3;
  puVar1[1] = (char)((uint)((undefined2 *)param_1)[1] >> 8);
  puVar1[2] = (char)((uint)((undefined2 *)param_1)[2] >> 8);
  puVar1[3] = param_2;
  return;
}



