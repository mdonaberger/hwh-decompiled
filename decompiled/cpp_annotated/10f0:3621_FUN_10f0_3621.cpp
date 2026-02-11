//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:3621_FUN_10f0_3621.c
// Function: 10f0:3621_FUN_10f0_3621
// Address: 10f0:3621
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

/* Function: FUN_10f0_3621 at 10f0:3621 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_3621(undefined4 param_1,char param_2,long param_3)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(char *)(iVar1 + 2) == '\x01') {
    FUN_10f0_3498(iVar1,uVar2);
  }
  else if (*(char *)(iVar1 + 2) == '\x02') {
    FUN_10f0_3524(iVar1,uVar2);
  }
  if (param_2 != '\0') {
    FUN_10f0_35f2(iVar1,uVar2);
  }
  *(long *)(iVar1 + 0x28) = param_3 + -0x40000000;
  return;
}



