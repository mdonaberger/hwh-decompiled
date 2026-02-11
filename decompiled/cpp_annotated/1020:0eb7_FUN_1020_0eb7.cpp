//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:0eb7_FUN_1020_0eb7.c
// Function: 1020:0eb7_FUN_1020_0eb7
// Address: 1020:0eb7
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_0eb7 at 1020:0eb7 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_0eb7(void)

{
  long *plVar1;
  char cVar2;
  undefined1 uVar3;
  int iVar4;
  int *piVar5;
  long *unaff_SS;
  // Register variable - x86 register passed by caller
  int local_594 [701];
  undefined2 uStack_1a;
  int *local_18;
  int *piStack_16;
  int *piStack_14;
  long *plVar6;
  long *plVar7;
  
  FUN_1000_41cb();
  if (*(char *)0xfee == '\0') {
    FUN_10e0_0cc1();
    FUN_10a0_030f();
  }
  else {
    FUN_10a0_0378();
    FUN_1020_0c86();
    cVar2 = FUN_1118_0ed5();
    if (cVar2 == '\0') {
      _piStack_14 = (int *)CONCAT22(unaff_SS,local_594);
      piStack_16 = (int *)s_Too_many_rects_in_one_time_slice_1150_1118;
      // String constant reference
      local_18 = (int *)0xf08;
      FUN_1020_0ca3();
      _piStack_14 = (int *)0xfe61118;
      piStack_16 = (int *)((char *)s_Sorry__the_software_for_your_pri_1150_0efb + 0x21);
      // String constant reference
      FUN_1118_0c32();
    }
    piVar5 = (int *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    if (*(long *)0x5648 != 0) {
      plVar6 = (long *)(long *)*(undefined4 *)0x5648;
      plVar7 = (long *)((ulong)*(undefined4 *)0x5648 >> 0x10);
      do {
        if ((*(char *)((int)plVar6 + 0x2e) != '\0') ||
           ((plVar6[5] != 0 && (*(long *)((int)plVar6[5] + 0x2c) == *(long *)0xff0)))) {
          if ((long *)CONCAT22(plVar7,plVar6) == (long *)*(long *)0x5652) {
            plVar6 = (long *)0x0;
            FUN_1020_1321();
          }
          if (*(char *)((int)plVar6 + 0x2e) == '\0') {
            _piStack_14 = (int *)CONCAT22((int)unaff_SS[5],piVar5);
            piVar5 = (int *)((char *)s_No_room_for_animation_record_1150_10ec + 4);
            // String constant reference
            piStack_16 = (int *)((char *)s_RemoveFileReference_1150_0faf + 3);
            // String constant reference
            uVar3 = FUN_10f0_3ef8();
            uStack_1a = CONCAT11(uVar3,(undefined1)uStack_1a);
          }
          else {
            uStack_1a = CONCAT11(1,(undefined1)uStack_1a);
            _piStack_14 = (int *)CONCAT22(0xf90,piStack_14);
            FUN_1020_01b0();
          }
          plVar6 = unaff_SS;
          if (uStack_1a._1_1_ != '\0') {
            _piStack_14 = (int *)CONCAT22(unaff_SS + 3,piVar5);
            piStack_16 = (int *)s_SetIdle_1_1150_0fd7;
            // String constant reference
            cVar2 = FUN_1020_1f10();
            if (cVar2 != '\0') {
              _piStack_14 = (int *)CONCAT22(unaff_SS,local_594);
              local_18 = (int *)0xffa;
              piStack_16 = piVar5;
              FUN_1020_0ca3();
              plVar6 = plVar7;
            }
          }
          *(undefined2 *)((int)plVar6 + 0x12) = 0;
          *(undefined2 *)(plVar6 + 4) = 0;
          *(undefined2 *)((int)plVar6 + 0xe) = 0;
          *(undefined2 *)(plVar6 + 3) = 0;
          *(undefined1 *)((int)plVar6 + 0x2e) = 0;
        }
        plVar1 = *(long **)CONCAT22(plVar7,plVar6);
        plVar6 = (long *)plVar1;
        plVar7 = (long *)((ulong)plVar1 >> 0x10);
      } while (plVar1 != (long *)*(long *)0x5648);
    }
    for (iVar4 = 0; iVar4 < local_594[0]; iVar4 = iVar4 + 1) {
      _piStack_14 = (int *)0x0;
      piStack_16 = (int *)0x0;
      uStack_1a = 0x1086;
      local_18 = piVar5;
      FUN_1020_22e7();
    }
    *(undefined1 *)0xfee = 0;
  }
  *(long *)0xff0 = *(long *)0xff0 + 1;
  return;
}



