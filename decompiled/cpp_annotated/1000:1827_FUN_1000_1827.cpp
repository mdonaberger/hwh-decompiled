//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1827_FUN_1000_1827.c
// Function: 1000:1827_FUN_1000_1827
// Address: 1000:1827
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Memory free - Frees allocated memory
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

/* Function: FUN_1000_1827 at 1000:1827 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_1827(void)

{
  undefined2 uVar1;
  
  uVar1 = FUN_1000_1767(0x2042,DAT_1150_4124 * 6,0);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  uVar1 = FUN_1000_17ab(uVar1);
  return uVar1;
}



