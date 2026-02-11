//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c0:0afc_FUN_10c0_0afc.c
// Function: 10c0:0afc_FUN_10c0_0afc
// Address: 10c0:0afc
// Segment: 10c0 - Code segment - Additional application functions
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

/* Function: FUN_10c0_0afc at 10c0:0afc */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c0_0afc(void)

{
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 **local_8;
  
  local_8 = (undefined2 **)0xb0e;
  FUN_1000_41cb();
  local_8 = &local_8;
  FUN_1050_18ec(*(undefined2 *)0x1d66,(char *)s_configuration_1150_1d9f);
  // String constant reference
  return;
}



