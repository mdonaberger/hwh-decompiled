//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:0d30_FUN_1068_0d30.c
// Function: 1068:0d30_FUN_1068_0d30
// Address: 1068:0d30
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

/* Function: FUN_1068_0d30 at 1068:0d30 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_0d30(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined4 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  while( true ) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    if (*(long *)(iVar1 + 0xc) != 0) {
      uVar3 = *(undefined4 *)(iVar1 + 0xc);
      while( true ) {
        uVar2 = (undefined2)((ulong)uVar3 >> 0x10);
        iVar1 = (int)uVar3;
        if (*(char *)(iVar1 + 0x18) == '\0') {
          return iVar1;
        }
        if (*(long *)(iVar1 + 0x14) == 0) break;
        uVar3 = *(undefined4 *)(iVar1 + 0x14);
        while (uVar2 = (undefined2)((ulong)uVar3 >> 0x10), *(long *)((int)uVar3 + 0x10) != 0) {
          uVar3 = *(undefined4 *)((int)uVar3 + 0x10);
        }
      }
      return 0;
    }
    if ((*(long *)(iVar1 + 8) == 0) || (*(char *)((int)*(undefined4 *)(iVar1 + 8) + 0x18) == '\0'))
    break;
    param_1 = *(undefined4 *)(iVar1 + 8);
  }
  return 0;
}



