//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c0:0cbc_FUN_10c0_0cbc.c
// Function: 10c0:0cbc_FUN_10c0_0cbc
// Address: 10c0:0cbc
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

/* Function: FUN_10c0_0cbc at 10c0:0cbc */

byte * __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c0_0cbc(byte *param_1,byte *param_2)

{
  uint uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = (uint)*param_1 + (uint)*param_2;
  if (0xff < uVar1) {
    uVar1 = 0xff;
  }
  FUN_1120_103c((byte *)param_2 + 1,param_2._2_2_,(byte *)param_1 + *param_1 + 1,param_1._2_2_);
                    /* WARNING: Store size is inaccurate */
  *(int *)param_1 = (int)uVar1 >> 0xf;
  return (byte *)param_1;
}



