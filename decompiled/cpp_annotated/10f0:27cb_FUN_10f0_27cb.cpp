//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:27cb_FUN_10f0_27cb.c
// Function: 10f0:27cb_FUN_10f0_27cb
// Address: 10f0:27cb
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_27cb at 10f0:27cb */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_27cb(uint param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  _local_8 = 0;
  if (param_1 == 1) {
    uVar1 = FUN_10f0_2702();
    _local_8 = CONCAT22(in_DX,uVar1);
  }
  else if (param_1 == 2) {
    uVar1 = FUN_10f0_2745();
    _local_8 = CONCAT22(in_DX,uVar1);
  }
  else if (param_1 == 3) {
    uVar1 = FUN_10f0_2788();
    _local_8 = CONCAT22(in_DX,uVar1);
  }
  if (_local_8 == 0) {
    _local_8 = (ulong)param_1;
    FUN_1050_19ba((char *)s_MakeSpriteRec_returning_nil_1150_2de9);
    // String constant reference
  }
  return local_8;
}



