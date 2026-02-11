//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:021a_FUN_10a8_021a.c
// Function: 10a8:021a_FUN_10a8_021a
// Address: 10a8:021a
// Segment: 10a8 - Unknown segment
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

/* Function: FUN_10a8_021a at 10a8:021a */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_021a(int param_1,undefined1 *param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  switch(param_1) {
  case 1:
    *param_2 = 0;
    return 1;
  case 2:
    FUN_1000_156c((undefined1 *)param_2,param_2._2_2_,0x18db);
    return 1;
  case 3:
  case 4:
  case 5:
    FUN_1000_156c((undefined1 *)param_2,param_2._2_2_,0x15cd);
    return 1;
  case 6:
    FUN_1000_156c((undefined1 *)param_2,param_2._2_2_,0x16ce);
    return 1;
  case 7:
    FUN_1000_156c((undefined1 *)param_2,param_2._2_2_,0x17cf);
    return 1;
  }
  param_1 = param_1 + -8;
  if ((-1 < param_1) && (param_1 < *(int *)0x18d0)) {
    FUN_1000_156c((undefined1 *)param_2,param_2._2_2_,param_1 * 0x100 + 0x6c68);
    return 1;
  }
  return 0;
}



