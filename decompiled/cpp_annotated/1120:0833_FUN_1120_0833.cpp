//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:0833_FUN_1120_0833.c
// Function: 1120:0833_FUN_1120_0833
// Address: 1120:0833
// Segment: 1120 - Code segment - Additional system functions
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1120_0833 at 1120:0833 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_0833(long param_1)

{
  char cVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long *plVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  cVar1 = FUN_1120_06ed((int)param_1,param_1._2_2_);
  if (cVar1 != '\0') {
    plVar3 = (long *)CONCAT22(param_1._2_2_,(long *)((int)param_1 + -0x10));
    if (*plVar3 != 0x11111111) {
      plVar3 = (long *)CONCAT22(param_1._2_2_,param_1._2_2_);
      unaff_SI = FUN_1120_07aa((int)param_1);
      if (unaff_SI == 0) {
        param_1 = 0;
      }
    }
    if (param_1 != 0) {
      *(long *)((char *)s_GetSaveFileName_1150_3bc5 + 0x11) =
      // String constant reference
           *(long *)((char *)s_GetSaveFileName_1150_3bc5 + 0x11) + -1;
           // String constant reference
      uVar2 = (undefined2)((ulong)plVar3 >> 0x10);
      *(long *)0x3bda = *(long *)0x3bda - ((long *)plVar3)[1];
      *plVar3 = -0x66666667;
      FUN_1120_00e6();
      if ((char)((uint)uVar2 >> 8) == '\0') {
        GLOBALUNLOCK(0x1000,unaff_SI);
        // Register variable - x86 register passed by caller
        GLOBALFREE((char *)s_AppEventMessage_1150_11da + 6,unaff_SI);
        // String constant reference
        // Register variable - x86 register passed by caller
      }
      else {
        FUN_1000_45f7((int)param_1 + -0x10,param_1._2_2_);
      }
    }
  }
  return;
}



