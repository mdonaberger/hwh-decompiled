//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:14ff_FUN_10e0_14ff.c
// Function: 10e0:14ff_FUN_10e0_14ff
// Address: 10e0:14ff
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

/* Function: FUN_10e0_14ff at 10e0:14ff */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_14ff(undefined2 param_1,undefined2 param_2)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 uVar5;
  long lVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar5 = CONCAT22(unaff_SI,unaff_DI);
  FUN_10e0_0000((char *)s_getMacSND__d__d__1150_2502);
  // String constant reference
  iVar2 = FUN_10a8_060b(0x39,uVar5);
  lVar6 = CONCAT22(in_DX,iVar2);
  if (lVar6 == 0) {
    *(undefined2 *)0x2026 = 0x44c;
    return 0;
  }
  *(undefined2 *)(iVar2 + 0x32) = param_2;
  *(undefined2 *)(iVar2 + 0x34) = param_1;
  uVar3 = FUN_10e0_03d3();
  uVar4 = (undefined2)((ulong)lVar6 >> 0x10);
  iVar2 = (int)lVar6;
  *(undefined2 *)(iVar2 + 0xe) = in_DX;
  *(undefined2 *)(iVar2 + 0xc) = uVar3;
  if (*(long *)(iVar2 + 0xc) == 0) {
    FUN_1120_0833(iVar2,uVar4);
    *(undefined2 *)0x2026 = 0x44d;
    return 0;
  }
  uVar3 = FUN_10a0_1a1e(*(undefined2 *)(iVar2 + 0xc));
  uVar4 = (undefined2)((ulong)lVar6 >> 0x10);
  iVar2 = (int)lVar6;
  *(undefined2 *)(iVar2 + 0x26) = in_DX;
  *(undefined2 *)(iVar2 + 0x24) = uVar3;
  if (0x20000 < *(long *)(iVar2 + 0x24)) {
    *(byte *)(iVar2 + 0x38) = *(byte *)(iVar2 + 0x38) | 0x20;
    *(undefined4 *)(iVar2 + 8) = 0;
    return iVar2;
  }
  if (0 < *(long *)(iVar2 + 0x24)) {
    uVar3 = FUN_10e0_0468(param_1);
    iVar2 = (int)lVar6;
    uVar4 = (undefined2)((ulong)lVar6 >> 0x10);
    if (CONCAT22(in_DX,uVar3) == 0) {
      if (*(long *)(iVar2 + 0xc) != 0) {
        FUN_10c0_1450(*(undefined2 *)(iVar2 + 0xc),*(undefined2 *)(iVar2 + 0xe));
      }
      FUN_1120_0833((int)lVar6,(int)((ulong)lVar6 >> 0x10));
      *(undefined2 *)0x2026 = 0x44d;
      return 0;
    }
    cVar1 = FUN_10e0_12f2(iVar2,uVar4);
    if (cVar1 == '\0') {
      return 0;
    }
    return (int)lVar6;
  }
  if (*(long *)(iVar2 + 0xc) != 0) {
    FUN_10c0_1450(*(undefined2 *)(iVar2 + 0xc),*(undefined2 *)(iVar2 + 0xe));
  }
  FUN_1120_0833((int)lVar6,(int)((ulong)lVar6 >> 0x10));
  *(undefined2 *)0x2026 = 0x44d;
  return 0;
}



