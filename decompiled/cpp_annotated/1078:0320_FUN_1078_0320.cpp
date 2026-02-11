//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1078:0320_FUN_1078_0320.c
// Function: 1078:0320_FUN_1078_0320
// Address: 1078:0320
// Segment: 1078 - Unknown segment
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

/* Function: FUN_1078_0320 at 1078:0320 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1078_0320(undefined2 *param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  undefined2 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  _local_8 = param_1;
  while (local_8 < (undefined2 *)param_1 + 0x2e2) {
    uVar1 = (undefined2)((ulong)_local_8 >> 0x10);
    local_8[1] = 0x1078;
    *_local_8 = 0x2e6;
    _local_8 = (undefined2 *)CONCAT22(uVar1,local_8 + 2);
  }
  return;
}



