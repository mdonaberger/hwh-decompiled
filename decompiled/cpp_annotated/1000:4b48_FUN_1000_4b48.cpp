//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4b48_FUN_1000_4b48.c
// Function: 1000:4b48_FUN_1000_4b48
// Address: 1000:4b48
// Segment: 1000 - Main code segment - Core application logic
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

/* Function: FUN_1000_4b48 at 1000:4b48 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4b48(uint param_1)

{
  int iVar1;
  
  iVar1 = 0;
  do {
    if ((byte)((undefined1 *)&DAT_1150_4c98)[iVar1] == param_1) {
    // Data reference: segment 1150 (Data segment - Global data and strings)
      return iVar1;
    }
    iVar1 = iVar1 + 1;
  } while (iVar1 < 6);
  return -1;
}



