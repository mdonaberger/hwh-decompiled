//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:0dd8_FUN_1000_0dd8.c
// Function: 1000:0dd8_FUN_1000_0dd8
// Address: 1000:0dd8
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Dialogue parser - Parses dialogue scripts from .hhi files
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

/* Function: FUN_1000_0dd8 at 1000:0dd8 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_0dd8(int *param_1)

{
  int *piVar1;
  
  if (*param_1 == 4) {
    piVar1 = (int *)param_1 + 0xb;
    piVar1[0] = 0;
    piVar1[1] = 0;
    piVar1[2] = 0;
    piVar1[3] = 0;
  }
  else if (*param_1 != 5) {
    return 0;
  }
  return 1;
}



