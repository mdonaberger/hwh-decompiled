//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:1859_FUN_10e0_1859.c
// Function: 10e0:1859_FUN_10e0_1859
// Address: 10e0:1859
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

/* Function: FUN_10e0_1859 at 10e0:1859 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_1859(long param_1)

{
  char cVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long lVar4;
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 != 0) {
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    if ((*(byte *)(iVar2 + 0x38) & 0x20) == 0) {
      if (*(long *)(iVar2 + 8) != 0) {
        unaff_SI = (undefined2)((ulong)*(undefined4 *)(iVar2 + 8) >> 0x10);
        *(undefined4 *)(iVar2 + 8) = 0;
        if (((*(int *)(iVar2 + 0x32) < 0) ||
            ((*(uint *)((*(int *)(iVar2 + 0x32) >> 4) * 2 + 0x7834) &
             1 << (*(byte *)(iVar2 + 0x32) & 0xf)) == 0)) &&
           (cVar1 = FUN_10e0_172c(unaff_SI), cVar1 == '\0')) {
          FUN_10c0_1450(unaff_SI);
          // Register variable - x86 register passed by caller
        }
      }
    }
    else {
      lVar4 = *(long *)(iVar2 + 0xc);
      *(undefined4 *)(iVar2 + 0xc) = 0;
      if ((lVar4 != 0) &&
         ((*(int *)(iVar2 + 0x32) < 0 ||
          ((*(uint *)((*(int *)(iVar2 + 0x32) >> 4) * 2 + 0x7834) &
           1 << (*(byte *)(iVar2 + 0x32) & 0xf)) == 0)))) {
        uVar5 = (undefined2)((ulong)lVar4 >> 0x10);
        lVar4 = CONCAT22(uVar5,uVar5);
        cVar1 = FUN_10e0_1790(uVar5);
        if (cVar1 == '\0') {
          uVar5 = (undefined2)((ulong)lVar4 >> 0x10);
          lVar4 = CONCAT22(uVar5,uVar5);
          FUN_10c0_1450(uVar5);
        }
      }
      unaff_SI = (undefined2)((ulong)lVar4 >> 0x10);
      if (*(long *)(iVar2 + 8) != 0) {
        FUN_1120_0ddd(*(undefined2 *)(iVar2 + 8),*(undefined2 *)(iVar2 + 10));
      }
    }
    FUN_1120_0833(iVar2,uVar3,unaff_SI);
    // Register variable - x86 register passed by caller
  }
  return;
}



