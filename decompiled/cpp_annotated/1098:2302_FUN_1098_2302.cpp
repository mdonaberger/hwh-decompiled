//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:2302_FUN_1098_2302.c
// Function: 1098:2302_FUN_1098_2302
// Address: 1098:2302
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_2302 at 1098:2302 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_2302(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined1 param_6,int *param_7)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1098_2358(param_1,param_2,param_3,param_4,param_5,
                CONCAT11((char)((uint)(((int *)param_7)[3] - ((int *)param_7)[1]) >> 8),param_6),
                ((int *)param_7)[3] - ((int *)param_7)[1],((int *)param_7)[2] - *param_7,
                (int *)param_7,param_7._2_2_,0);
  return;
}



