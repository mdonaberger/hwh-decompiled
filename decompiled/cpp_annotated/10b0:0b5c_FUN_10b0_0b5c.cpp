//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:0b5c_FUN_10b0_0b5c.c
// Function: 10b0:0b5c_FUN_10b0_0b5c
// Address: 10b0:0b5c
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

/* Function: FUN_10b0_0b5c at 10b0:0b5c */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10b0_0b5c(undefined2 param_1,undefined2 param_2,undefined1 param_3,undefined1 param_4)

{
  undefined1 extraout_AH;
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_10b0_08ab(param_1,param_2,CONCAT11(extraout_AH,param_3),CONCAT11(extraout_AH,param_4))
  ;
  if (((*(long *)0x193c == 0) || (*(int *)((int)*(undefined4 *)0x193c + 0x20) == 0)) ||
     (*(long *)((int)*(undefined4 *)0x193c + 0x36) == 0)) {
    FUN_10a8_0e38((char *)s_Engine_has_no_active_script__Qui_1150_1b9b);
    // String constant reference
    uVar1 = 0xbb9;
    FUN_10c0_0fbb();
  }
  return uVar1;
}



