//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1008:11a4_FUN_1008_11a4.c
// Function: 1008:11a4_FUN_1008_11a4
// Address: 1008:11a4
// Segment: 1008 - Unknown segment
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

/* Function: FUN_1008_11a4 at 1008:11a4 */

undefined4 __cdecl16near  // Near call - same segment (16-bit) FUN_1008_11a4(int param_1)

{
  int iVar1;
  undefined2 uVar2;
  int local_6;
  
  FUN_1000_41cb();
  _local_6 = DAT_1150_076c;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  iVar1 = 0;
  while( true ) {
    if (DAT_1150_0770 <= iVar1) {
    // Data reference: segment 1150 (Data segment - Global data and strings)
      return 0;
    }
    uVar2 = (undefined2)((ulong)_local_6 >> 0x10);
    if (*(int *)((int)_local_6 + 6) == param_1) break;
    _local_6 = CONCAT22(uVar2,(int)_local_6 + 0x6d0);
    iVar1 = iVar1 + 1;
  }
  return _local_6;
}



