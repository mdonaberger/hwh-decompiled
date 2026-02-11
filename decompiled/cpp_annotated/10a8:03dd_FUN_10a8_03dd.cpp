//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:03dd_FUN_10a8_03dd.c
// Function: 10a8:03dd_FUN_10a8_03dd
// Address: 10a8:03dd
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

/* Function: FUN_10a8_03dd at 10a8:03dd */

undefined * __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_03dd(undefined4 param_1)

{
  undefined *puVar1;
  uint uVar2;
  long in_EDX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined *local_8;
  
  FUN_1000_41cb();
  puVar1 = (undefined *)FUN_1120_0d03();
  _local_8 = (undefined *)CONCAT22((int)in_EDX,puVar1);
  if (_local_8 != (undefined *)0x0) {
    _local_8 = &UNK_1120_040d;
    uVar2 = FUN_1120_03cc();
    if (160000 < (long)((ulong)uVar2 | in_EDX << 0x10)) {
    // Register variable - x86 register passed by caller
      *(undefined1 *)0x7168 = 0;
      goto LAB_10a8_0462;
    }
  }
  if (_local_8 == (undefined *)0x0) {
    FUN_1120_0da4(param_1);
    FUN_1038_022a();
    if (*(char *)0x7168 == '\0') {
      *(undefined1 *)0x7168 = 1;
    }
    _local_8 = &UNK_1038_0462;
    FUN_10a8_110e();
  }
LAB_10a8_0462:
  return local_8;
}



