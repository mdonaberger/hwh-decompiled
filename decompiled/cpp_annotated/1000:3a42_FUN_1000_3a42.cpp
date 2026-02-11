//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:3a42_FUN_1000_3a42.c
// Function: 1000:3a42_FUN_1000_3a42
// Address: 1000:3a42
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

/* Function: FUN_1000_3a42 at 1000:3a42 */

undefined4 __cdecl16near  // Near call - same segment (16-bit) FUN_1000_3a42(void)

{
  uint in_AX;
  // Register variable - x86 register passed by caller
  int iVar1;
  int in_CX;
  // Register variable - x86 register passed by caller
  int in_DX;
  // Register variable - x86 register passed by caller
  uint in_BX;
  // Register variable - x86 register passed by caller
  
  iVar1 = 0;
  if (in_DX != 0) {
    iVar1 = in_DX * in_BX;
  }
  if (in_CX != 0) {
    iVar1 = in_CX * in_AX + iVar1;
  }
  return CONCAT22((int)((ulong)in_AX * (ulong)in_BX >> 0x10) + iVar1,
  // Register variable - x86 register passed by caller
                  (int)((ulong)in_AX * (ulong)in_BX));
                  // Register variable - x86 register passed by caller
}



