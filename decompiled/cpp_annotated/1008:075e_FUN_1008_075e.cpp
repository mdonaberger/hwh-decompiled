//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1008:075e_FUN_1008_075e.c
// Function: 1008:075e_FUN_1008_075e
// Address: 1008:075e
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

/* Function: FUN_1008_075e at 1008:075e */

undefined2 __cdecl16near  // Near call - same segment (16-bit) FUN_1008_075e(undefined2 param_1)

{
  int iVar1;
  
  FUN_1000_41cb();
  iVar1 = FUN_1008_120e(param_1);
  if (iVar1 == 0) {
    return 0;
  }
  return 1;
}



