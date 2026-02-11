//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:1eca_FUN_1098_1eca.c
// Function: 1098:1eca_FUN_1098_1eca
// Address: 1098:1eca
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

/* Function: FUN_1098_1eca at 1098:1eca */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_1eca(undefined4 param_1,undefined2 param_2,undefined2 param_3,int *param_4,int *param_5)

{
  int *piVar1;
  int *piVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  piVar1 = (int *)param_4;
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  piVar2 = (int *)param_5;
  if ((piVar2[3] - piVar2[1] == piVar1[3] - piVar1[1]) &&
     (piVar2[2] - *param_5 == piVar1[2] - *param_4)) {
    BITBLT();
  }
  else {
    STRETCHBLT(0x1000,0xcc0020,piVar1[2] - *param_4,piVar1[3] - piVar1[1],*param_4,piVar1[1],
               *(undefined2 *)((int)param_1 + 2),piVar2[2] - *param_5,piVar2[3] - piVar2[1],*param_5
               ,piVar2[1]);
  }
  return;
}



