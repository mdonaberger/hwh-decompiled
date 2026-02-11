//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:41fe_FUN_1000_41fe.c
// Function: 1000:41fe_FUN_1000_41fe
// Address: 1000:41fe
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

/* Function: FUN_1000_41fe at 1000:41fe */

undefined4 __cdecl16near  // Near call - same segment (16-bit) FUN_1000_41fe(void)

{
  undefined2 in_AX;
  // Register variable - x86 register passed by caller
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  
  func_0x100041f4();
  return CONCAT22(in_DX,in_AX);
  // Register variable - x86 register passed by caller
}



