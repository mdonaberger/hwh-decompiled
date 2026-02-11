//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:055f_FUN_1098_055f.c
// Function: 1098:055f_FUN_1098_055f
// Address: 1098:055f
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

/* Function: FUN_1098_055f at 1098:055f */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_055f(undefined4 param_1,int param_2)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  char *pcVar4;
  
  pcVar4 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)(iVar2 + 10);
  *(int *)(iVar2 + 10) = param_2;
  if (param_2 == 0) {
    if (*(int *)(iVar2 + 0x18) != 0) {
      pcVar4 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      SELECTPALETTE(0x1000,0,*(undefined2 *)(iVar2 + 0x18));
      // Select palette - Selects logical palette into DC
      *(undefined2 *)(iVar2 + 0x18) = 0;
    }
  }
  else {
    FUN_1098_05cf(iVar2,uVar3);
  }
  if (iVar1 != 0) {
    DELETEOBJECT(pcVar4,iVar1);
  }
  return;
}



