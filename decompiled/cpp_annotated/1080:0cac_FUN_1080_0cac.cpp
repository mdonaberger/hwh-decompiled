//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:0cac_FUN_1080_0cac.c
// Function: 1080:0cac_FUN_1080_0cac
// Address: 1080:0cac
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

/* Function: FUN_1080_0cac at 1080:0cac */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_0cac(void)

{
  char cVar1;
  int iVar2;
  
  FUN_1000_41cb();
  FUN_1080_07a6();
  while (iVar2 = FUN_10c0_0b96(), iVar2 == 0) {
    FUN_10a8_004f();
    cVar1 = FUN_1050_1dc7();
    if (cVar1 != '\0') {
      FUN_1080_07a6();
    }
  }
  return;
}



