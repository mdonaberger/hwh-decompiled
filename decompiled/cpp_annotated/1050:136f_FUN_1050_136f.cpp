//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1050:136f_FUN_1050_136f.c
// Function: 1050:136f_FUN_1050_136f
// Address: 1050:136f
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

/* Function: FUN_1050_136f at 1050:136f */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1050_136f(undefined2 param_1,undefined2 param_2,int *param_3)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = 0;
  while( true ) {
    if (9 < iVar1) {
      *param_3 = -1;
      return 0xffd6;
    }
    if (*(char *)(iVar1 * 0x101 + 0x5830) == '\0') break;
    iVar1 = iVar1 + 1;
  }
  FUN_1118_009e(param_1,param_2,iVar1 * 0x101 + 0x5730);
  *(undefined1 *)(iVar1 * 0x101 + 0x5830) = 1;
  *param_3 = iVar1;
  return 0;
}



