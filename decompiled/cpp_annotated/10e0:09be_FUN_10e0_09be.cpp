//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:09be_FUN_10e0_09be.c
// Function: 10e0:09be_FUN_10e0_09be
// Address: 10e0:09be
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

/* Function: FUN_10e0_09be at 10e0:09be */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_09be(void)

{
  char cVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10e0_0000((char *)s_qwaveNext_p____d_1150_21cc);
  // String constant reference
  if (*(int *)0x203a < 4) {
    cVar1 = FUN_10e0_22f6();
    if (cVar1 == '\0') {
      if (*(int *)0x203a == 0) {
        FUN_10e0_0814();
      }
    }
    else {
      cVar1 = FUN_10e0_24d4();
      if (cVar1 == '\0') {
        return;
      }
      FUN_10e0_22dd();
      while ((*(int *)0x203a < 4 && (cVar1 = FUN_10e0_22f6(), cVar1 != '\0'))) {
        cVar1 = FUN_10e0_24d4();
        if (cVar1 == '\0') {
          return;
        }
        FUN_10e0_22dd();
      }
    }
  }
  FUN_10e0_19aa();
  return;
}



