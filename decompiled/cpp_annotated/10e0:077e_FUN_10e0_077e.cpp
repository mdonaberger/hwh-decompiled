//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:077e_FUN_10e0_077e.c
// Function: 10e0:077e_FUN_10e0_077e
// Address: 10e0:077e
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

/* Function: FUN_10e0_077e at 10e0:077e */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_077e(undefined2 param_1,long param_2,undefined2 param_3)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_2 != 0) {
    for (iVar1 = 0; iVar1 < 0x1e; iVar1 = iVar1 + 1) {
      if (*(int *)(iVar1 * 8 + 0x7744) == 0 && *(int *)(iVar1 * 8 + 0x7746) == 0) {
        *(undefined2 *)(iVar1 * 8 + 0x7746) = param_2._2_2_;
        *(undefined2 *)(iVar1 * 8 + 0x7744) = (undefined2)param_2;
        *(undefined2 *)(iVar1 * 8 + 0x7748) = param_3;
        *(undefined2 *)(iVar1 * 8 + 0x774a) = param_1;
        return;
      }
    }
    FUN_1050_19ba((char *)s_MAXCALLBACKS_Exceeded__1150_2128);
    // String constant reference
  }
  return;
}



