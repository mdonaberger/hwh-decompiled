//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1118:0000_FUN_1118_0000.c
// Function: 1118:0000_FUN_1118_0000
// Address: 1118:0000
// Segment: 1118 - Unknown segment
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

/* Function: FUN_1118_0000 at 1118:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1118_0000(char *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,char *param_7)

{
  char cVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined1 local_104 [244];
  undefined2 uStack_10;
  undefined2 uStack_e;
  char *pcStack_c;
  undefined2 uStack_a;
  char *pcStack_8;
  
                    /* Segment:    36
                       Offset:     00064800
                       Length:     11c8
                       Min Alloc:  11c8
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  pcStack_8 = (char *)0x12;
  FUN_1000_41cb();
  if ((param_1 == (char *)0x0) || (*param_1 == '\0')) {
    pcStack_8 = (char *)param_7;
    uStack_a = param_2;
    pcStack_c = (char *)0x1000;
    uVar2 = 0x10a8;
    uStack_e = 0x46;
    cVar1 = FUN_10a8_021a();
    if (cVar1 == '\0') {
      *param_7 = '\0';
    }
  }
  else {
    pcStack_8 = (char *)param_1;
    uStack_a = param_7._2_2_;
    pcStack_c = (char *)param_7;
    uStack_e = 0x1000;
    uVar2 = 0x10c0;
    uStack_10 = 0x33;
    FUN_10c0_0ede();
  }
  uVar3 = uVar2;
  if (*param_7 != '\0') {
    pcStack_8 = (char *)0x37c0;
    uStack_a = param_7._2_2_;
    pcStack_c = (char *)param_7;
    uVar3 = 0x1000;
    uStack_10 = 0x6c;
    uStack_e = uVar2;
    FUN_1000_14b6();
  }
  pcStack_8 = local_104;
  uStack_a = param_4;
  pcStack_c = (char *)param_3;
  uStack_10 = 0x80;
  uStack_e = uVar3;
  FUN_10c0_0e35();
  pcStack_8 = local_104;
  uStack_a = param_7._2_2_;
  pcStack_c = (char *)param_7;
  uStack_e = 0x10c0;
  uStack_10 = 0x94;
  FUN_1000_14b6();
  return;
}



