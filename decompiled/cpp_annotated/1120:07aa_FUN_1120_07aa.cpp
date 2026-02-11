//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:07aa_FUN_1120_07aa.c
// Function: 1120:07aa_FUN_1120_07aa
// Address: 1120:07aa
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

/* Function: FUN_1120_07aa at 1120:07aa */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_07aa(long *param_1)

{
  char cVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  cVar1 = FUN_1120_06ed((long *)param_1,param_1._2_2_);
  if (cVar1 != '\0') {
    param_1 = (long *)CONCAT22(param_1._2_2_,(long *)((int)(long *)param_1 + -0x10));
    if (((*param_1 != 0x11111111) && (*param_1 != 0x22222222)) && (*param_1 != 0x33333333)) {
      FUN_1120_0269(0xff91);
      return 0;
    }
    iVar2 = GLOBALHANDLE(0x1000,param_1._2_2_);
    if (iVar2 != 0) {
      return iVar2;
    }
    FUN_1120_0269(0xff91);
  }
  return 0;
}



