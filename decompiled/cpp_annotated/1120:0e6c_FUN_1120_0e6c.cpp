//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:0e6c_FUN_1120_0e6c.c
// Function: 1120:0e6c_FUN_1120_0e6c
// Address: 1120:0e6c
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

/* Function: FUN_1120_0e6c at 1120:0e6c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_0e6c(undefined4 *param_1,undefined4 param_2)

{
  char cVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *(undefined4 *)0x3bec = param_1;
  cVar1 = FUN_1120_0752((undefined4 *)param_1,param_1._2_2_);
  if (cVar1 != '\0') {
    uVar2 = FUN_1120_0951(*(undefined2 *)param_1,*(undefined2 *)((int)(undefined4 *)param_1 + 2),
                          param_2);
    if (*(int *)0x3be6 == 0) {
      *param_1 = CONCAT22(in_DX,uVar2);
      ((undefined4 *)param_1)[1] = param_2;
    }
  }
  *(undefined4 *)0x3bec = 0;
  return;
}



