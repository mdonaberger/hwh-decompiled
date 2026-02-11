//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:0dac_FUN_1080_0dac.c
// Function: 1080:0dac_FUN_1080_0dac
// Address: 1080:0dac
// Segment: 1080 - Code segment - Additional application functions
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

/* Function: FUN_1080_0dac at 1080:0dac */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_0dac(undefined2 param_1,undefined2 param_2)

{
  undefined2 local_c;
  undefined2 uStack_a;
  undefined2 *puStack_8;
  
  puStack_8 = (undefined2 *)0xdbe;
  FUN_1000_41cb();
  puStack_8 = &local_c;
  uStack_a = param_2;
  local_c = param_1;
  FUN_10c0_0582();
  puStack_8 = &local_c;
  uStack_a = 0x10c0;
  local_c = 0xdda;
  FUN_1080_0d89();
  return;
}



