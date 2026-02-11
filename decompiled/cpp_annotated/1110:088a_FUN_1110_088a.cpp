//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:088a_FUN_1110_088a.c
// Function: 1110:088a_FUN_1110_088a
// Address: 1110:088a
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Command dispatch - Dispatches menu/toolbar commands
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

/* Function: FUN_1110_088a at 1110:088a */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_088a(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((*(int *)0x8b4c != 0) && (*(long *)0x62ce != 0)) {
    iVar1 = FUN_1128_0f01(*(undefined2 *)0x62ce,*(undefined2 *)0x62d0);
    if (iVar1 != 0) {
      iVar1 = TRANSLATEACCELERATOR
                        ((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10,param_1,param_2
                        // String constant reference
                         ,*(undefined2 *)0x8b4c);
      if (iVar1 != 0) {
        return 1;
      }
    }
  }
  return 0;
}



