//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:001d_FUN_10d0_001d.c
// Function: 10d0:001d_FUN_10d0_001d
// Address: 10d0:001d
// Segment: 10d0 - Code segment - Additional application functions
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

/* Function: FUN_10d0_001d at 10d0:001d */

int * __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_001d(int *param_1,int *param_2,int *param_3,int *param_4)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  do {
    while( true ) {
      iVar1 = *param_1;
      iVar2 = *param_2;
      if (iVar1 != iVar2) break;
      param_1 = (int *)CONCAT22(param_1._2_2_,(int *)param_1 + 1);
      param_2._0_2_ = (int *)param_2 + 1;
      if (iVar1 == 0x7fff) {
        if (param_4 <= (int *)param_3) {
          return (int *)0x0;
        }
        *param_3 = 0x7fff;
        return (int *)param_2;
      }
    }
    if (iVar1 < iVar2) {
      param_1 = (int *)CONCAT22(param_1._2_2_,(int *)param_1 + 1);
      if (param_4 <= (int *)param_3) {
        return (int *)0x0;
      }
      *param_3 = iVar1;
    }
    else {
      param_2 = (int *)CONCAT22(param_2._2_2_,(int *)param_2 + 1);
      if (param_4 <= (int *)param_3) {
        return (int *)0x0;
      }
      *param_3 = iVar2;
    }
    param_3 = (int *)CONCAT22(param_3._2_2_,(int *)param_3 + 1);
  } while( true );
}



