//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:1bf9_FUN_10e0_1bf9.c
// Function: 10e0:1bf9_FUN_10e0_1bf9
// Address: 10e0:1bf9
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

/* Function: FUN_10e0_1bf9 at 10e0:1bf9 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_1bf9(undefined4 param_1,long param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  int iVar4;
  long lVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(byte *)(iVar1 + 0x38) & 0x20) == 0) {
    iVar4 = (int)*(undefined4 *)(iVar1 + 0x10) + (int)*(undefined4 *)(iVar1 + 0x14);
  }
  else {
    if (*(long *)0x203c == 0) {
      uVar2 = FUN_10a8_054e(0x4000);
      *(undefined2 *)0x203e = in_DX;
      *(undefined2 *)0x203c = uVar2;
      if (*(long *)0x203c == 0) {
        FUN_1050_19ba();
      }
    }
    lVar5 = param_2;
    FUN_10a0_1c3d(*(undefined2 *)(iVar1 + 0xc),*(undefined2 *)(iVar1 + 0xe),
                  *(long *)(iVar1 + 0x14) + *(long *)(iVar1 + 0x18),(int)param_2,
                  (int)((ulong)param_2 >> 0x10));
    iVar4 = (int)lVar5;
    if (8 < *(int *)(iVar1 + 0x30)) {
      param_2 = param_2 / 2;
      FUN_10c8_0000(param_2);
      iVar4 = (int)param_2;
    }
  }
  return iVar4;
}



