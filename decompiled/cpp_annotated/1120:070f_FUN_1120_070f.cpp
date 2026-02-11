//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:070f_FUN_1120_070f.c
// Function: 1120:070f_FUN_1120_070f
// Address: 1120:070f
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

/* Function: FUN_1120_070f at 1120:070f */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_070f(undefined4 param_1)

{
  uint uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1120_06ba((undefined2)param_1,param_1._2_2_);
  if ((char)uVar1 != '\0') {
    uVar1 = param_1._2_2_;
    if (param_1._2_2_ == (uint)((ulong)*(undefined4 *)0x3bf0 >> 0x10)) {
      return (uint)CONCAT31((uint3)(byte)((ulong)param_1 >> 0x18),1);
    }
  }
  return uVar1 & 0xff00;
}



