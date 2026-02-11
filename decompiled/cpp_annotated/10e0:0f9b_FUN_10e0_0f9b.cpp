//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0f9b_FUN_10e0_0f9b.c
// Function: 10e0:0f9b_FUN_10e0_0f9b
// Address: 10e0:0f9b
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

/* Function: FUN_10e0_0f9b at 10e0:0f9b */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0f9b(int param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char *pcVar4;
  int *piVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10e0_0000((char *)s_qwaveMMDone_1150_2392);
  // String constant reference
  if ((param_1 != 0) && (param_1 != *(int *)0x2024)) {
    return 1;
  }
  if (*(int *)0x2022 != 0) {
    piVar5 = (int *)*(undefined4 *)((int)param_2 + 0xc);
    iVar2 = ISBADWRITEPTR(0x1000,0x11,(int *)piVar5);
    if (iVar2 == 0) {
      cVar1 = '\x01';
    }
    else {
      uVar3 = (undefined2)((ulong)piVar5 >> 0x10);
      piVar5 = (int *)CONCAT22(uVar3,(char *)s_If_you_have_access_to_the_intern_1150_0531 + 0x49);
      // String constant reference
      pcVar4 = (char *)s__IsBadWritePtr_thisSndBuff_sizeo_1150_23d2;
      // String constant reference
      iVar2 = ISBADWRITEPTR((char *)s_AppEventMessage_1150_11da + 6,0x11,0x57a);
      // String constant reference
      cVar1 = FUN_1050_1ada(iVar2 == 0,uVar3,pcVar4);
    }
    if (cVar1 != '\0') {
      *piVar5 = 1;
      *(int *)0x2038 = *(int *)0x2038 + -1;
      while( true ) {
        uVar3 = (undefined2)((ulong)piVar5 >> 0x10);
        if (*(long *)((int *)piVar5 + 6) == 0) break;
        piVar5 = *(int **)((int *)piVar5 + 6);
        if (*piVar5 == 0) {
          *(int *)0x2038 = *(int *)0x2038 + -1;
        }
        *piVar5 = 1;
      }
    }
    FUN_10e0_02bd((int)param_2,(int)((ulong)param_2 >> 0x10));
  }
  return 1;
}



