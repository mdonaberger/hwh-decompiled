//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:0321_FUN_10b0_0321.c
// Function: 10b0:0321_FUN_10b0_0321
// Address: 10b0:0321
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_0321 at 10b0:0321 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_0321(undefined2 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  undefined2 unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb();
  uVar1 = FUN_1080_0b10(param_1,param_2,1,&stack0xfff8);
  if (CONCAT22(unaff_SI,unaff_SS) != 0) {
    FUN_1050_19ba((char *)s_LoadScript__LoadLibraryUsingPath_1150_19d4);
    // String constant reference
    uVar1 = 0;
  }
  return uVar1;
}



