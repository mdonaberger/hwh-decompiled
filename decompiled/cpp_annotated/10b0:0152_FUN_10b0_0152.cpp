//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:0152_FUN_10b0_0152.c
// Function: 10b0:0152_FUN_10b0_0152
// Address: 10b0:0152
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

/* Function: FUN_10b0_0152 at 10b0:0152 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_0152(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long lVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1080_005c((long)*(char *)0x62e2);
  lVar2 = CONCAT22(in_DX,uVar1);
  *(undefined1 *)0x62e2 = 0;
  if (lVar2 == 0) {
    FUN_1050_19ba((char *)s_Play_function_returned_kStatusEr_1150_1986);
    // String constant reference
    lVar2 = -1;
  }
  return (int)lVar2;
}



