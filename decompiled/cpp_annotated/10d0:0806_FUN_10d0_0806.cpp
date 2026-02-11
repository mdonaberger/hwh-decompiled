//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:0806_FUN_10d0_0806.c
// Function: 10d0:0806_FUN_10d0_0806
// Address: 10d0:0806
// Segment: 10d0 - Code segment - Additional application functions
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

/* Function: FUN_10d0_0806 at 10d0:0806 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_0806(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  *(undefined2 *)(iVar1 + 0x19) = 0;
  *(undefined2 *)(iVar1 + 0x15) = 0;
  *(undefined2 *)(iVar1 + 0x17) = 0;
  *(undefined2 *)(iVar1 + 0x13) = 0;
  *(undefined1 *)(iVar1 + 0x12) = 0;
  return;
}



