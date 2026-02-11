//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:094e_FUN_10d0_094e.c
// Function: 10d0:094e_FUN_10d0_094e
// Address: 10d0:094e
// Segment: 10d0 - Code segment - Additional application functions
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

/* Function: FUN_10d0_094e at 10d0:094e */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_094e(long *param_1,long param_2)

{
  uint uVar1;
  byte extraout_AH;
  ulong uVar2;
  undefined2 uVar3;
  long in_EDX;
  // Register variable - x86 register passed by caller
  long *plVar4;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)in_EDX;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  plVar4 = (long *)param_1;
  plVar4[1] = 0x2800;
  if (param_2 == 0) {
    uVar1 = FUN_10a8_03dd(plVar4[1]);
    uVar2 = (ulong)uVar1;
    param_2 = CONCAT22(uVar3,uVar1);
  }
  else {
    uVar1 = FUN_1120_0e33((undefined2)param_2,param_2._2_2_);
    uVar2 = (ulong)uVar1 | in_EDX << 0x10;
    if ((long)uVar2 < plVar4[1]) {
      uVar1 = FUN_1120_0e6c((undefined2)param_2,param_2._2_2_,plVar4[1]);
      uVar2 = (ulong)uVar1;
    }
    else {
      plVar4[1] = uVar2;
    }
  }
  if (param_2 != 0) {
    FUN_1120_0fd1((undefined2)param_2,(int)((ulong)param_2 >> 0x10));
    *param_1 = param_2;
    plVar4[2] = *(long *)*param_1;
    FUN_10d0_090a(plVar4,uVar5);
    return (uint)CONCAT31((uint3)extraout_AH,1);
  }
  return (uint)uVar2 & 0xff00;
}



