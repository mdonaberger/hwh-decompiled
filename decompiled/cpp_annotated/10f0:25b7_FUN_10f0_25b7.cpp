//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:25b7_FUN_10f0_25b7.c
// Function: 10f0:25b7_FUN_10f0_25b7
// Address: 10f0:25b7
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

/* Function: FUN_10f0_25b7 at 10f0:25b7 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_25b7(undefined4 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10f0_24fd((int)param_1,param_1._2_2_);
  *(undefined4 *)((int)param_1 + 0x40) = 0;
  *(undefined2 *)((int)param_1 + 0x50) = 0;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) | 4;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) & 0xfe;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) & 0xfd;
  *(undefined1 *)((int)param_1 + 0x52) = 0;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) | 8;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) | 0x10;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) & 0x1f;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) | 0x80;
  *(undefined4 *)((int)param_1 + 0x44) = 0;
  *(undefined4 *)((int)param_1 + 0x48) = 0;
  *(undefined4 *)((int)param_1 + 0x4c) = 0xffffffff;
  *(undefined1 *)((int)param_1 + 2) = 1;
  return;
}



