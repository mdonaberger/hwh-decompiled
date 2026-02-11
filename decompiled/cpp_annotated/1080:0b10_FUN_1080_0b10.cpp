//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:0b10_FUN_1080_0b10.c
// Function: 1080:0b10_FUN_1080_0b10
// Address: 1080:0b10
// Segment: 1080 - Code segment - Additional application functions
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

/* Function: FUN_1080_0b10 at 1080:0b10 */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_0b10(undefined2 param_1,undefined2 param_2,char *param_3,ulong *param_4)

{
  undefined2 uVar1;
  char cVar2;
  int iVar3;
  uint unaff_DI;
  // Register variable - x86 register passed by caller
  char *pcVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_114 [244];
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  char *pcStack_18;
  char *pcStack_16;
  undefined2 uStack_14;
  undefined2 uStack_12;
  char *pcStack_10;
  char *pcVar5;
  
  pcVar4 = (char *)0x1000;
  FUN_1000_41cb();
  pcVar5 = (char *)0x0;
  while( true ) {
    pcStack_10 = param_3;
    uStack_12 = param_2;
    uStack_14 = param_1;
    pcStack_18 = (char *)0xbf8;
    pcStack_16 = pcVar4;
    cVar2 = FUN_1080_097f();
    if (cVar2 == '\0') break;
    iVar3 = 0;
    while (uVar1 = *(undefined2 *)(iVar3 * 4 + 0x1374),
          CONCAT22(uVar1,*(undefined2 *)(iVar3 * 4 + 0x1372)) != 0) {
      FUN_10e0_0cc1();
      pcStack_10 = local_114;
      pcStack_18 = param_3;
      uStack_1a = param_2;
      uStack_1c = param_1;
      uStack_1e = 0x10e0;
      uStack_20 = 0xb57;
      pcStack_16 = pcVar5;
      uStack_12 = uVar1;
      FUN_1080_08c4();
      pcStack_10 = local_114;
      uStack_12 = 0x10e0;
      uStack_14 = 0xb6b;
      FUN_1118_009e();
      SETERRORMODE();
      pcStack_10 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      uStack_12 = 0xb84;
      unaff_DI = LOADLIBRARY();
      if (unaff_DI < 0x21) {
      // Register variable - x86 register passed by caller
        *param_4 = (ulong)unaff_DI;
      }
      else {
        *param_4 = 0;
      }
      pcStack_10 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      pcVar4 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      uStack_12 = 0xbab;
      SETERRORMODE();
      if (*param_4 != 2) goto LAB_1080_0c01;
      iVar3 = iVar3 + 1;
    }
    pcVar5 = pcVar5 + 1;
  }
LAB_1080_0c01:
  FUN_10e0_0cc1();
  return unaff_DI;
  // Register variable - x86 register passed by caller
}



