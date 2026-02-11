//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1038:0167_FUN_1038_0167.c
// Function: 1038:0167_FUN_1038_0167
// Address: 1038:0167
// Segment: 1038 - Unknown segment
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

/* Function: FUN_1038_0167 at 1038:0167 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1038_0167(undefined2 param_1,undefined4 param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  undefined2 unaff_CS;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 uVar2;
  
  uVar2 = CONCAT22(unaff_CS,0x179);
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(long *)0x11f6 != 0) {
    uVar2 = *(undefined4 *)0x11f6;
    *(undefined4 *)0x11f6 = *(undefined4 *)((int)*(undefined4 *)0x11f6 + 0x18);
    uVar1 = (undefined2)((ulong)uVar2 >> 0x10);
    *(undefined2 *)((int)uVar2 + 0x1d) = param_1;
    *(undefined4 *)((int)uVar2 + 0x1f) = param_2;
    FUN_1000_4a8f(0x1000,1);
  }
  FUN_1050_19ba((char *)s_Failure_with_no_catch_block_acti_1150_11fa);
  // String constant reference
  FUN_1120_15b5(uVar2);
  return;
}



