//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0468_FUN_10e0_0468.c
// Function: 10e0:0468_FUN_10e0_0468
// Address: 10e0:0468
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_0468 at 10e0:0468 */

undefined4 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0468(void)

{
  undefined4 *puVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined4 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  puVar1 = (undefined4 *)FUN_10e0_039d();
  _local_8 = (undefined4 *)CONCAT22(in_DX,puVar1);
  if (((_local_8 != (undefined4 *)0x0) && (*(int *)*_local_8 != 1)) && (*(int *)*_local_8 != 2)) {
    return (undefined4 *)0x0;
  }
  return puVar1;
}



