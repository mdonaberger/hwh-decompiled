//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1100:05fc_FUN_1100_05fc.c
// Function: 1100:05fc_FUN_1100_05fc
// Address: 1100:05fc
// Segment: 1100 - Unknown segment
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

/* Function: FUN_1100_05fc at 1100:05fc */

undefined4 ** __cdecl16far  // Far call - cross-segment (16-bit) FUN_1100_05fc(undefined4 **param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_CS;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 **local_8;
  
  _local_8 = (undefined4 ***)CONCAT22(unaff_CS,0x60e);
  FUN_1000_41cb();
  _local_8 = (undefined4 ***)param_1;
  if (param_1 != (undefined4 **)0x0) {
    _local_8 = (undefined4 ***)CONCAT22(unaff_SS,&local_8);
    FUN_10a8_06c8();
    _local_8 = (undefined4 ***)0x10a8062f;
    uVar2 = FUN_1120_15d9();
                    /* WARNING: Load size is inaccurate */
    puVar1 = *_local_8;
    ((undefined2 *)puVar1)[1] = in_DX;
    *puVar1 = uVar2;
  }
  return local_8;
}



