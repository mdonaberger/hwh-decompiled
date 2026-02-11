//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1050:129e_FUN_1050_129e.c
// Function: 1050:129e_FUN_1050_129e
// Address: 1050:129e
// Segment: 1050 - Code segment - Additional application functions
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

/* Function: FUN_1050_129e at 1050:129e */

int __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1050_129e(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4,
             undefined2 param_5,undefined2 param_6,undefined1 *param_7)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FUN_1050_136f(param_1,param_2,param_5,param_6);
  *param_7 = 0;
  if (iVar1 != 0) {
    if ((iVar1 == -199) || (iVar1 == -0x27)) {
      iVar1 = FUN_1050_134c(param_1,param_2);
    }
    if ((iVar1 == -0x2b) || (iVar1 == 0)) {
      iVar1 = FUN_1050_1335(param_1,param_2,param_3,param_4);
      if (iVar1 == 0) {
        *param_7 = 1;
        iVar1 = FUN_1050_136f(param_1,param_2,param_5,param_6);
      }
    }
  }
  return iVar1;
}



