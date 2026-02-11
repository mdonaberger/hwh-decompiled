//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:2c76_FUN_10e0_2c76.c
// Function: 10e0:2c76_FUN_10e0_2c76
// Address: 10e0:2c76
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_2c76 at 10e0:2c76 */

int __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10e0_2c76(undefined2 param_1,undefined2 param_2,undefined2 param_3,long param_4,
             undefined4 param_5)

{
  undefined2 uVar1;
  undefined4 *puVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_5c [68];
  char *pcStack_18;
  char *pcStack_16;
  char *pcStack_14;
  undefined4 local_c;
  undefined4 *puVar3;
  
  FUN_1000_41cb();
  pcStack_14 = (char *)s_qwaveAddMacSND__lx__lx__1150_28a9;
  // String constant reference
  pcStack_16 = (char *)0x1000;
  pcStack_18 = (char *)s_image_buf_free_newest_logic_erro_1150_2c84 + 0x20;
  // String constant reference
  FUN_10e0_0000();
  *(undefined2 *)0x2020 = 0;
  if (*(int *)0x2022 == 0) {
    if (param_4 == 0) {
      uVar1 = FUN_10e0_11db();
      param_4 = CONCAT22(in_DX,uVar1);
    }
    if (param_4 != 0) {
      puVar2 = (undefined4 *)FUN_10e0_14ff();
      puVar3 = (undefined4 *)CONCAT22(in_DX,puVar2);
      if (puVar3 == (undefined4 *)0x0) {
        pcStack_14 = local_5c;
        pcStack_16 = (char *)0x1000;
        pcStack_18 = (char *)s_Attempt_to_load_sprite_image_id_e_1150_2d7c + 0x25;
        // String constant reference
        _WSPRINTF();
        pcStack_14 = local_5c;
        pcStack_16 = (char *)s_AppEventMessage_1150_11da + 6;
        // String constant reference
        pcStack_18 = (char *)s_Attempt_to_load_sprite_image_id_e_1150_2d7c + 0x37;
        // String constant reference
        FUN_1050_19ba();
        pcStack_14 = (char *)0x1050;
        pcStack_16 = (char *)s_LoadSpriteImage_1150_2dba + 10;
        // String constant reference
        FUN_10e0_077e();
      }
      else {
        *puVar3 = 0;
        *(byte *)(puVar2 + 0xe) = *(byte *)(puVar2 + 0xe) & 0xef;
        *(undefined2 *)((int)puVar2 + 0x36) = param_3;
        puVar2[1] = param_5;
        if (*(int *)((int)param_4 * 4 + 0x7592) == 0 && *(int *)((int)param_4 * 4 + 0x7594) == 0) {
          *(undefined2 *)((int)param_4 * 4 + 0x7594) = in_DX;
          *(undefined2 *)((int)param_4 * 4 + 0x7592) = puVar2;
        }
        else {
          for (local_c = (long *)CONCAT22(*(undefined2 *)((int)param_4 * 4 + 0x7594),
                                          (long *)*(undefined2 *)((int)param_4 * 4 + 0x7592));
              *local_c != 0; local_c = (long *)*local_c) {
          }
          *local_c = (long)puVar3;
        }
        FUN_10a0_1241();
        pcStack_14 = (char *)0x10a0;
        pcStack_16 = (char *)s_Attempt_to_load_sprite_image_id_e_1150_2d7c + 0xf;
        // String constant reference
        POSTMESSAGE();
        // Post message - Places message in queue (asynchronous)
      }
    }
    return (int)param_4;
  }
  return 0;
}



