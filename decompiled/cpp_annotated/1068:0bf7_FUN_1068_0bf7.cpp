//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:0bf7_FUN_1068_0bf7.c
// Function: 1068:0bf7_FUN_1068_0bf7
// Address: 1068:0bf7
// Segment: 1068 - Unknown segment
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

/* Function: FUN_1068_0bf7 at 1068:0bf7 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_0bf7(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined4 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = 0;
  while( true ) {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    if (*(long *)(iVar2 + 0x10) != 0) {
      uVar5 = *(undefined4 *)(iVar2 + 0x10);
      while( true ) {
        uVar4 = (undefined2)((ulong)uVar5 >> 0x10);
        iVar3 = (int)uVar5;
        iVar2 = iVar1;
        if ((*(char *)(iVar3 + 0x18) == '\0') && (iVar2 = iVar1 + -1, iVar1 == 0)) break;
        if (*(long *)(iVar3 + 0x14) == 0) {
          return 0;
        }
        uVar5 = *(undefined4 *)(iVar3 + 0x14);
        iVar1 = iVar2;
      }
      return iVar3;
    }
    if (*(long *)(iVar2 + 8) == 0) break;
    param_1 = *(undefined4 *)(iVar2 + 8);
    if (*(char *)((int)param_1 + 0x18) == '\0') {
      iVar1 = iVar1 + 1;
    }
  }
  return 0;
}



