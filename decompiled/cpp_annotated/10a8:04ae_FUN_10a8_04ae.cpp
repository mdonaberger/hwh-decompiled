//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:04ae_FUN_10a8_04ae.c
// Function: 10a8:04ae_FUN_10a8_04ae
// Address: 10a8:04ae
// Segment: 10a8 - Unknown segment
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

/* Function: FUN_10a8_04ae at 10a8:04ae */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_04ae(undefined4 param_1)

{
  undefined2 uVar1;
  uint uVar2;
  long in_EDX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1120_0d25(param_1);
  uVar3 = 0;
  if (CONCAT22((int)in_EDX,uVar1) != 0) {
    uVar3 = 0x4de;
    uVar2 = FUN_1120_03cc();
    if (160000 < (long)((ulong)uVar2 | in_EDX << 0x10)) {
    // Register variable - x86 register passed by caller
      *(undefined1 *)0x7168 = 0;
    }
  }
  FUN_1038_022a();
  return uVar3;
}



