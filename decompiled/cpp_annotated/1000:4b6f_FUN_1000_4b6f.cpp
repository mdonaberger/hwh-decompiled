//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4b6f_FUN_1000_4b6f.c
// Function: 1000:4b6f_FUN_1000_4b6f
// Address: 1000:4b6f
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

/* Function: FUN_1000_4b6f at 1000:4b6f */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4b6f(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = FUN_1000_4b48(param_1);
  if (iVar1 == -1) {
    DAT_1150_0030 = 0x13;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    uVar2 = 0xffff;
  }
  else {
    uVar2 = *(undefined2 *)(iVar1 * 4 + 0x4c80);
    *(undefined2 *)(iVar1 * 4 + 0x4c82) = param_3;
    *(undefined2 *)(iVar1 * 4 + 0x4c80) = param_2;
  }
  return uVar2;
}



