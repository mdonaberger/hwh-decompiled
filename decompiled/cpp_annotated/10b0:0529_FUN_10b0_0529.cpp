//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:0529_FUN_10b0_0529.c
// Function: 10b0:0529_FUN_10b0_0529
// Address: 10b0:0529
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_0529 at 10b0:0529 */

undefined1 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_0529(long param_1,undefined2 param_2,undefined2 param_3)

{
  char cVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined1 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar4 = 0;
  if ((param_1 != 0) &&
     (uVar3 = (undefined2)((ulong)param_1 >> 0x10), iVar2 = (int)param_1,
     *(int *)(iVar2 + 0x20) != 0)) {
    FUN_10b0_03bd(iVar2 + 0x22,uVar3);
    *(undefined4 *)(iVar2 + 0x2a) = 0xffffff84;
    cVar1 = FUN_10b0_04d9(*(undefined2 *)(iVar2 + 0x20),param_2,param_3,iVar2 + 0x22);
    uVar4 = 0;
    if (cVar1 != '\0') {
      cVar1 = FUN_10b0_0401(iVar2,uVar3,iVar2 + 0x22);
      uVar4 = (undefined1)((uint)uVar3 >> 8);
      if (cVar1 == '\0') {
        uVar4 = 0;
      }
    }
  }
  return uVar4;
}



