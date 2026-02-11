//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f8:0553_FUN_10f8_0553.c
// Function: 10f8:0553_FUN_10f8_0553
// Address: 10f8:0553
// Segment: 10f8 - Unknown segment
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

/* Function: FUN_10f8_0553 at 10f8:0553 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f8_0553(int *param_1)

{
  int iVar1;
  undefined1 local_604 [1522];
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined1 *puStack_e;
  
  FUN_1000_41cb();
  for (iVar1 = 0; iVar1 < 0x100; iVar1 = iVar1 + 1) {
    puStack_e = (undefined1 *)(*param_1 + iVar1 * 8 + 10);
    uStack_10 = 0x1000;
    uStack_12 = 0x594;
    FUN_1000_480f();
  }
  for (iVar1 = 0; iVar1 < 0x100; iVar1 = iVar1 + 1) {
    puStack_e = local_604 + iVar1 * 6;
    uStack_10 = 0x1000;
    uStack_12 = 0x5d5;
    FUN_1000_480f();
  }
  return;
}



