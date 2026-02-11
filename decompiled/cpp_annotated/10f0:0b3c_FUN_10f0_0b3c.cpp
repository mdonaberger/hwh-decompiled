//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:0b3c_FUN_10f0_0b3c.c
// Function: 10f0:0b3c_FUN_10f0_0b3c
// Address: 10f0:0b3c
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

/* Function: FUN_10f0_0b3c at 10f0:0b3c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_0b3c(undefined4 param_1)

{
  undefined4 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_c;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = *(undefined4 *)0x8892;
  _local_c = CONCAT22(unaff_SS,0x884e);
  *(undefined4 *)((int)uVar1 + 0x48) = param_1;
  *(undefined4 *)0x8892 = param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined4 *)((int)param_1 + 0x44) = uVar1;
  *(undefined4 *)((int)param_1 + 0x48) = _local_c;
  return;
}



