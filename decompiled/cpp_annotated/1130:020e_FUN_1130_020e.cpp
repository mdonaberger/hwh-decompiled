//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1130:020e_FUN_1130_020e.c
// Function: 1130:020e_FUN_1130_020e
// Address: 1130:020e
// Segment: 1130 - Unknown segment
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1130_020e at 1130:020e */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1130_020e(undefined2 param_1)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 extraout_DX;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  char *pcVar5;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(int *)0x3c44 == 0) {
    *(undefined2 *)0x3c4e = param_1;
    uVar1 = REGISTERWINDOWMESSAGE(0x1000,(char *)s_SVSyncMessages_1150_3c9a);
    // Register window message - Registers unique window message
    // String constant reference
    *(undefined2 *)0x3c4c = uVar1;
    *(undefined2 *)0x3c4a = 0;
    uVar2 = GETPRIVATEPROFILEINT
                      ((char *)s_AppEventMessage_1150_11da + 6,(char *)s___engine_ini_1150_3cbc,
                      // String constant reference
                       unaff_SS,100,(char *)s_maxdelay_1150_3cb3,unaff_SS,
                       // String constant reference
                       // Register variable - x86 register passed by caller
                       (char *)s_softvoice_1150_3ca9);
                       // String constant reference
    *(ulong *)0x3c56 = (ulong)uVar2;
    uVar1 = SETERRORMODE((char *)s_AppEventMessage_1150_11da + 6,0x8000);
    // String constant reference
    uVar3 = LOADLIBRARY((char *)s_AppEventMessage_1150_11da + 6,(char *)s_SVTTS_dll_1150_3cc9);
    // String constant reference
    *(undefined2 *)0x8dbc = uVar3;
    uVar3 = LOADLIBRARY();
    *(undefined2 *)0x8dbe = uVar3;
    pcVar5 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    SETERRORMODE();
    if (0x20 < *(int *)0x8dbc) {
      pcVar5 = (char *)0x10a8;
      uVar3 = extraout_DX;
      uVar1 = FUN_10a8_04ae(0x2000,uVar1);
      *(undefined2 *)0x3c52 = uVar3;
      *(undefined2 *)0x3c50 = uVar1;
      if (*(long *)0x3c50 == 0) {
        FREELIBRARY(0x10a8,*(undefined2 *)0x8dbc);
        return *(undefined2 *)0x3c44;
      }
      *(undefined4 *)0x8db8 = *(undefined4 *)*(undefined4 *)0x3c50;
      *(undefined2 *)0x3c46 = 1;
      *(undefined2 *)0x3c44 = 1;
      uVar1 = FUN_1130_00aa((char *)s_SVOpenSpeech_20_1150_3cde);
      // String constant reference
      *(undefined2 *)0x8dc2 = uVar3;
      *(undefined2 *)0x8dc0 = uVar1;
      uVar1 = FUN_1130_00aa((char *)s_SVCloseSpeech_4_1150_3cee);
      // String constant reference
      *(undefined2 *)0x8dc6 = uVar3;
      *(undefined2 *)0x8dc4 = uVar1;
      uVar1 = FUN_1130_00aa(0x3cfe);
      *(undefined2 *)0x8dca = uVar3;
      *(undefined2 *)0x8dc8 = uVar1;
      uVar1 = FUN_1130_00aa((char *)s_SVTextToPhon_24_1150_3d08);
      // String constant reference
      *(undefined2 *)0x8dd6 = uVar3;
      *(undefined2 *)0x8dd4 = uVar1;
      uVar1 = FUN_1130_00aa((char *)s_SVNarrate_20_1150_3d18);
      // String constant reference
      *(undefined2 *)0x8dda = uVar3;
      *(undefined2 *)0x8dd8 = uVar1;
      uVar1 = FUN_1130_00aa((char *)s_SVGetErrorText_12_1150_3d25);
      // String constant reference
      *(undefined2 *)0x8dde = uVar3;
      *(undefined2 *)0x8ddc = uVar1;
      uVar1 = FUN_1130_00aa(0x3d37);
      *(undefined2 *)0x8dce = uVar3;
      *(undefined2 *)0x8dcc = uVar1;
      uVar1 = FUN_1130_00aa(0x3d41);
      *(undefined2 *)0x8dd2 = uVar3;
      *(undefined2 *)0x8dd0 = uVar1;
      uVar1 = FUN_1130_00aa((char *)s_SVSetRate_8_1150_3d4c);
      // String constant reference
      *(undefined2 *)0x8de2 = uVar3;
      *(undefined2 *)0x8de0 = uVar1;
      uVar1 = FUN_1130_00aa((char *)s_SVSetPitch_8_1150_3d58);
      // String constant reference
      *(undefined2 *)0x8de6 = uVar3;
      *(undefined2 *)0x8de4 = uVar1;
      uVar1 = FUN_1130_00aa((char *)s_SVSetF0Perturb_8_1150_3d65);
      // String constant reference
      *(undefined2 *)0x8dea = uVar3;
      *(undefined2 *)0x8de8 = uVar1;
      uVar1 = FUN_1130_00aa(0x3d76);
      *(undefined2 *)0x8dee = uVar3;
      *(undefined2 *)0x8dec = uVar1;
      uVar1 = FUN_1130_00aa(0x3d85);
      *(undefined2 *)0x8df2 = uVar3;
      *(undefined2 *)0x8df0 = uVar1;
      uVar1 = FUN_1130_00aa((char *)s_SVSetVowelFactor_8_1150_3d93);
      // String constant reference
      *(undefined2 *)0x8df6 = uVar3;
      *(undefined2 *)0x8df4 = uVar1;
      uVar1 = FUN_1130_00aa((char *)s_SVSetPersonality_8_1150_3da6);
      // String constant reference
      *(undefined2 *)0x8dfa = uVar3;
      *(undefined2 *)0x8df8 = uVar1;
      uVar1 = FUN_1130_00aa((char *)s_SVSetVoicingMode_8_1150_3db9);
      // String constant reference
      *(undefined2 *)0x8dfe = uVar3;
      *(undefined2 *)0x8dfc = uVar1;
      uVar1 = FUN_1130_00aa(0x3dcc);
      *(undefined2 *)0x8e02 = uVar3;
      *(undefined2 *)0x8e00 = uVar1;
    }
    if ((*(int *)0x3c44 != 0) &&
       (iVar4 = (*(code *)*(undefined2 *)0x8dc0)(pcVar5,0,0,0xffff,*(undefined2 *)0x3c4e,0x3c54),
       iVar4 != 0)) {
      FUN_1130_0000((long)iVar4,(char *)s_Speech__svOpen_1150_3ddb);
      // String constant reference
    }
  }
  return *(undefined2 *)0x3c44;
}



