//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:05be_FUN_1110_05be.c
// Function: 1110:05be_FUN_1110_05be
// Address: 1110:05be
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Main application initialization - Initializes all subsystems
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

/* Function: FUN_1110_05be at 1110:05be */

undefined2 __stdcall16far FUN_1110_05be(void)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int extraout_DX;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  char *pcVar5;
  char *pcVar6;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 in_stack_0000000a;
  undefined2 in_stack_0000000c;
  undefined2 uVar7;
  undefined2 uVar8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1110_052f(in_stack_0000000c);
  iVar2 = FUN_1110_04e9(in_stack_0000000c);
  if (iVar2 != 0) {
    return 0;
  }
  uVar8 = 1;
  pcVar6 = (char *)0x1000;
  for (iVar2 = 0x40; pcVar5 = pcVar6, 0 < iVar2; iVar2 = iVar2 + -8) {
    pcVar5 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    iVar3 = SETMESSAGEQUEUE(pcVar6,iVar2);
    // Set message queue - Allocates application message queue
    if (iVar3 != 0) break;
    pcVar6 = pcVar5;
  }
  pcVar6 = pcVar5;
  if (iVar2 < 8) {
    pcVar6 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    FATALAPPEXIT(pcVar5,(char *)s_Unable_to_allocate_message_queue_1150_3561,unaff_SS);
    // Fatal app exit - Displays error message and exits application
    // String constant reference
    // Register variable - x86 register passed by caller
  }
  SETHANDLECOUNT(pcVar6,0x28);
  // Set handle count - Increases handle table size
  iVar2 = extraout_DX;
  FUN_1000_156c();
  iVar3 = FUN_1000_4b6f(8,0x4b1,(char *)s_NewAnimation_1_1150_1109 + 7);
  // String constant reference
  if ((iVar2 == -1) && (iVar3 == -1)) {
    FUN_1050_19ba((char *)s_Unable_to_install_FPE_signal_1150_3583);
    // String constant reference
  }
  uVar7 = in_stack_0000000c;
  uVar4 = LOADACCELERATORS();
  // Load accelerators - Loads accelerator table from resources
  *(undefined2 *)0x8b4c = uVar4;
  FUN_10a8_0080();
  iVar2 = FUN_10c0_0afc(0x35b5);
  if (iVar2 == 0) {
    cVar1 = FUN_1110_0362(uVar7);
    if (cVar1 != '\0') {
      cVar1 = FUN_1110_041b();
      if (cVar1 != '\0') {
        *(undefined2 *)0x341c = in_stack_0000000c;
        FUN_10a8_014e();
        cVar1 = FUN_1120_0000();
        if (cVar1 != '\0') {
          iVar2 = FUN_10a0_14ec();
          if (iVar2 == -1) {
            FUN_1110_0000(0x8a4c);
          }
          else {
            iVar2 = FUN_10e0_08ae();
            if (iVar2 == 0) {
              FUN_1110_0000(0x8a4c);
            }
            else {
              FUN_1128_07be(in_stack_0000000c,in_stack_0000000a,0xc19,
                            (char *)s_NewAnimation_1_1150_1109 + 7);
                            // String constant reference
              uVar8 = FUN_10c0_0f32();
            }
          }
          FUN_1110_0789();
        }
      }
    }
  }
  else {
    FUN_1000_156c(0x8a4c);
    FUN_1110_0000((char *)s_this_application_could_not_find_t_1150_35c0);
    // String constant reference
  }
  return uVar8;
}



