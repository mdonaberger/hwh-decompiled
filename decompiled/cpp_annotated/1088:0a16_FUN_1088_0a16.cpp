//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1088:0a16_FUN_1088_0a16.c
// Function: 1088:0a16_FUN_1088_0a16
// Address: 1088:0a16
// Segment: 1088 - Unknown segment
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

/* Function: FUN_1088_0a16 at 1088:0a16 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1088_0a16(long *param_1)

{
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 **local_e;
  long lVar1;
  
  FUN_1000_41cb();
  local_e = &local_e;
  FUN_1090_0000();
  if (*(long *)0x13d2 != 0) {
    lVar1 = *(long *)0x13d2;
    do {
      local_e = (undefined2 **)0x1090;
      FUN_1088_09a7();
      lVar1 = *(long *)CONCAT22((int)((ulong)lVar1 >> 0x10),param_1);
    } while (lVar1 != *(long *)0x13d2);
  }
  local_e = (undefined2 **)0xa7f;
  FUN_1090_003a();
  return;
}



