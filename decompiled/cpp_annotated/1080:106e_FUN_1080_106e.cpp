//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:106e_FUN_1080_106e.c
// Function: 1080:106e_FUN_1080_106e
// Address: 1080:106e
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

/* Function: FUN_1080_106e at 1080:106e */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_106e(int param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((*(int *)(param_1 * 8 + 0x61e6) != 0 || *(int *)(param_1 * 8 + 0x61e8) != 0) &&
     (*(int *)(param_1 * 8 + 0x61ea) != 0 || *(int *)(param_1 * 8 + 0x61ec) != 0)) {
    uVar1 = FUN_10c0_0560(*(undefined2 *)(param_1 * 8 + 0x61e6),
                          *(undefined2 *)(param_1 * 8 + 0x61e8));
    FUN_1080_06fa(*(undefined2 *)(param_1 * 8 + 0x61ea),*(undefined2 *)(param_1 * 8 + 0x61ec),
                  *(undefined2 *)(param_1 * 8 + 0x61e6),*(undefined2 *)(param_1 * 8 + 0x61e8),uVar1,
                  in_DX);
                  // Register variable - x86 register passed by caller
  }
  return;
}



