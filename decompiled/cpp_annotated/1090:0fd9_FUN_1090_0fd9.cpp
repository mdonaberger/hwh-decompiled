//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1090:0fd9_FUN_1090_0fd9.c
// Function: 1090:0fd9_FUN_1090_0fd9
// Address: 1090:0fd9
// Segment: 1090 - Code segment - Additional application functions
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

/* Function: FUN_1090_0fd9 at 1090:0fd9 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1090_0fd9(undefined4 *param_1)

{
  undefined4 *puVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined4 *)param_1;
  puVar1[4] = 0xffff8001;
  puVar1[3] = 0xffff8001;
  puVar1[2] = 0xffff8001;
  puVar1[1] = 0xffff8001;
  *param_1 = 0xffff8001;
  return;
}



