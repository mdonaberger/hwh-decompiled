//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1018:14d8_FUN_1018_14d8.c
// Function: 1018:14d8_FUN_1018_14d8
// Address: 1018:14d8
// Segment: 1018 - Unknown segment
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

/* Function: FUN_1018_14d8 at 1018:14d8 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1018_14d8(undefined4 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1018_1429((int)param_1,(int)((ulong)param_1 >> 0x10),param_2);
  if (CONCAT22(in_DX,uVar1) == 0) {
    uVar1 = FUN_1018_152b(param_1,param_2,0,0);
  }
  return uVar1;
}



