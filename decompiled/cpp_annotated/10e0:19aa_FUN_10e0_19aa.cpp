//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:19aa_FUN_10e0_19aa.c
// Function: 10e0:19aa_FUN_10e0_19aa
// Address: 10e0:19aa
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

/* Function: FUN_10e0_19aa at 10e0:19aa */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_19aa(void)

{
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 *puVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar2 = 1;
  do {
    if (4 < iVar2) {
      FUN_10e0_0000();
      return;
    }
    puVar4 = (undefined2 *)
             CONCAT22(*(undefined2 *)(iVar2 * 4 + 0x7594),
                      (undefined2 *)*(undefined2 *)(iVar2 * 4 + 0x7592));
    while (puVar4 != (undefined2 *)0x0) {
      uVar3 = (undefined2)((ulong)puVar4 >> 0x10);
      if ((*(byte *)((undefined2 *)puVar4 + 0x1c) & 0x10) == 0) break;
      uVar1 = *puVar4;
      *(undefined2 *)(iVar2 * 4 + 0x7594) = ((undefined2 *)puVar4)[1];
      *(undefined2 *)(iVar2 * 4 + 0x7592) = uVar1;
      FUN_10e0_1859();
      puVar4 = (undefined2 *)
               CONCAT22(*(undefined2 *)(iVar2 * 4 + 0x7594),
                        (undefined2 *)*(undefined2 *)(iVar2 * 4 + 0x7592));
    }
    iVar2 = iVar2 + 1;
  } while( true );
}



