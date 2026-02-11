//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e8:0715_FUN_10e8_0715.c
// Function: 10e8:0715_FUN_10e8_0715
// Address: 10e8:0715
// Segment: 10e8 - Unknown segment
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

/* Function: FUN_10e8_0715 at 10e8:0715 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e8_0715(int *param_1)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  for (iVar3 = 0; iVar3 < *param_1; iVar3 = iVar3 + 1) {
    iVar2 = ((int *)param_1)[iVar3 * 2 + 2];
    iVar1 = ((int *)param_1)[iVar3 * 2 + 1];
    if (*(long *)(iVar1 + 2) != 0) {
      FUN_1120_0ddd(*(undefined2 *)(iVar1 + 2),*(undefined2 *)(iVar1 + 4));
    }
    FUN_1120_0833(iVar2);
    iVar2 = FUN_1120_0284();
    if (iVar2 != 0) {
      FUN_1120_0284();
      FUN_1050_19ba((char *)s_Memory_error__1150_2af8);
      // String constant reference
    }
  }
  FUN_1120_0833((int *)param_1,param_1._2_2_);
  iVar3 = FUN_1120_0284();
  if (iVar3 != 0) {
    FUN_1120_0284();
    FUN_1050_19ba((char *)s_Memory_error__1150_2b18);
    // String constant reference
  }
  *(undefined2 *)0x631e = 0;
  return;
}



