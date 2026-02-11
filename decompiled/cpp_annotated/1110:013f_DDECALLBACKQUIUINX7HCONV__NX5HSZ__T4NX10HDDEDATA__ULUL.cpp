//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:013f_DDECALLBACKQUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL.c
// Function: 1110:013f_DDECALLBACKQUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL
// Address: 1110:013f
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Application function - Part of Hollywood High game logic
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

/* Function: @DDECALLBACK$QUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL at 1110:013f */

undefined2 __stdcall16far _DDECALLBACK_QUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL(void)

{
  int iVar1;
  undefined2 uVar2;
  undefined1 *puVar3;
  int extraout_DX;
  int iVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  int in_stack_00000010;
  int in_stack_00000012;
  int in_stack_00000014;
  int in_stack_00000016;
  uint in_stack_0000001e;
  undefined1 local_5c [60];
  undefined2 uStack_20;
  char *pcStack_1e;
  undefined1 *puStack_1c;
  undefined1 *local_c;
  undefined2 local_8;
  
  FUN_1000_41cb();
  if (in_stack_0000001e == 0x8002) {
    return 0;
  }
  if (in_stack_0000001e < 0x8003) {
    if (in_stack_0000001e == 0x1062) {
      if ((((*(int *)0x8a46 == in_stack_00000012) && (*(int *)0x8a44 == in_stack_00000010)) &&
          (in_stack_00000016 == *(int *)0x8a4a)) && (in_stack_00000014 == *(int *)0x8a48)) {
        uVar2 = 1;
      }
      else {
        uVar2 = 0;
      }
      return uVar2;
    }
    if (in_stack_0000001e == 0x4050) {
      Ordinal_16();
      puStack_1c = local_5c;
      pcStack_1e = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      uStack_20 = 0x1da;
      iVar4 = extraout_DX;
      iVar1 = FUN_1000_1634();
      if (iVar1 != 0 || iVar4 != 0) {
        puStack_1c = local_5c;
        pcStack_1e = (char *)0x1000;
        uStack_20 = 0x1ef;
        uVar2 = FUN_1000_1634();
        _local_8 = CONCAT22(iVar4,uVar2);
        puStack_1c = local_5c;
        pcStack_1e = (char *)0x1000;
        uStack_20 = 0x206;
        puVar3 = (undefined1 *)FUN_1000_1634();
        _local_c = (undefined1 *)CONCAT22(iVar4,puVar3);
        if ((_local_8 == 0) || (_local_c == (undefined1 *)0x0)) {
          return 0;
        }
        *_local_c = 0;
        puStack_1c = (undefined1 *)0x8b4e;
        pcStack_1e = (char *)0x1000;
        uStack_20 = 0x244;
        FUN_1000_156c();
      }
    }
  }
  else if (in_stack_0000001e == 0x80c2) {
    return 0;
  }
  return 0;
}



