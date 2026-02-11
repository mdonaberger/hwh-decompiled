//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:182d_FUN_10f0_182d.c
// Function: 10f0:182d_FUN_10f0_182d
// Address: 10f0:182d
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_182d at 10f0:182d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_182d(undefined4 param_1)

{
  byte bVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((((*(byte *)(iVar2 + 0x53) & 8) != 0) && ((*(byte *)(iVar2 + 0x53) & 0x10) != 0)) &&
     (*(char *)(iVar2 + 0x52) == '\0')) {
    FUN_10f0_368b(iVar2,uVar3,0);
  }
  if (*(char *)(iVar2 + 3) == '\0') {
    if (*(byte *)(iVar2 + 0x53) >> 5 == 4) {
      bVar1 = *(byte *)0x2b54;
    }
    else {
      bVar1 = *(byte *)(iVar2 + 0x53) >> 5;
    }
    if (bVar1 != 2) {
      if (*(byte *)(iVar2 + 0x53) >> 5 == 4) {
        bVar1 = *(byte *)0x2b54;
      }
      else {
        bVar1 = *(byte *)(iVar2 + 0x53) >> 5;
      }
      if (bVar1 != 3) {
        return;
      }
      if ((*(byte *)(iVar2 + 0x53) & 8) == 0) {
        return;
      }
      if ((*(byte *)(iVar2 + 0x53) & 0x10) == 0) {
        return;
      }
      if (*(char *)(iVar2 + 0x52) != '\0') {
        return;
      }
    }
    FUN_10f0_35b3(iVar2,uVar3);
  }
  return;
}



