//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:66f0_FUN_10f0_66f0.c
// Function: 10f0:66f0_FUN_10f0_66f0
// Address: 10f0:66f0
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

/* Function: FUN_10f0_66f0 at 10f0:66f0 */

/* WARNING: Restarted to delay deadcode elimination for space: stack */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_66f0(long param_1,long param_2)

{
  char cVar1;
  char *pcVar2;
  char *pcVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 ***local_18;
  undefined4 uStack_16;
  char *pcStack_12;
  undefined2 ****local_10;
  undefined2 ****local_8;
  undefined2 uVar4;
  
  FUN_1000_41cb();
  _local_8 = param_1;
  pcVar3 = (char *)0x1000;
  do {
    if (_local_8 == *(long *)0x88a2) {
      FUN_1088_0a8a();
      return;
    }
    local_8 = &local_10;
    local_10 = (undefined2 ****)((char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    uStack_16 = CONCAT22(0x6729,(undefined2)uStack_16);
    pcStack_12 = pcVar3;
    FUN_10f0_3e52();
    if (param_2 == 0) {
LAB_10f0_674f:
      if (*(long *)(local_8 + 8) != 0) {
        FUN_1098_202b();
      }
      pcVar2 = (char *)0x1098;
      local_10 = (undefined2 ****)0x677c;
      FUN_1098_1fa3();
      local_8 = (undefined2 *****)0x0;
      uVar4 = 0;
      local_10 = (undefined2 ****)*(int *)0x6314;
      pcStack_12 = (char *)*(undefined2 *)0x6312;
      uStack_16 = uRam00000014;
      local_18 = ppuRam0000000e;
      FUN_10f0_15fc(uRam0000000c);
    }
    else {
      local_8 = &local_18;
      local_10 = &local_10;
      pcVar2 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
      // String constant reference
      uStack_16 = CONCAT22(0x6748,(undefined2)uStack_16);
      pcStack_12 = pcVar3;
      cVar1 = FUN_1118_0de0();
      uVar4 = unaff_SS;
      if (cVar1 != '\0') goto LAB_10f0_674f;
    }
    _local_8 = *(long *)(local_8 + 2);
    pcVar3 = pcVar2;
  } while( true );
}



