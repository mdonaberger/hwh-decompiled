//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:26b7_FUN_10f0_26b7.c
// Function: 10f0:26b7_FUN_10f0_26b7
// Address: 10f0:26b7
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

/* Function: FUN_10f0_26b7 at 10f0:26b7 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_26b7(void)

{
  uint uVar1;
  undefined2 *puVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  for (iVar4 = 0; iVar4 < 30999; iVar4 = iVar4 + 1) {
    iVar3 = iVar4 >> 0xf;
    uVar1 = FUN_1000_3a24();
    puVar2 = (undefined2 *)(uVar1 + *(uint *)0x884a);
    iVar3 = (iVar3 + (uint)CARRY2(uVar1,*(uint *)0x884a)) * 0x100 + *(int *)0x884c;
    puVar2[1] = 0;
    *puVar2 = 0;
  }
  return;
}



