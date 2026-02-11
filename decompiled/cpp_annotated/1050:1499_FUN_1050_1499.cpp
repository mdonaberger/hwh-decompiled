//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1050:1499_FUN_1050_1499.c
// Function: 1050:1499_FUN_1050_1499
// Address: 1050:1499
// Segment: 1050 - Code segment - Additional application functions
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

/* Function: FUN_1050_1499 at 1050:1499 */

int __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1050_1499(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,char *param_7,long param_8,long *param_9)

{
  undefined2 *****pppppuVar1;
  int iVar2;
  long lVar3;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  char *pcVar4;
  char local_12;
  undefined2 ****local_10;
  char *pcStack_e;
  char *local_c;
  undefined2 ****ppppuStack_a;
  
  FUN_1000_41cb();
  *param_9 = 0;
  lVar3 = param_8 * 2 + 1;
  ppppuStack_a = (undefined2 ****)lVar3;
  local_c = (char *)0x1000;
  pcStack_e = (char *)s_AdjustColorTable_indicates_ctbl_a_1150_14b0 + 0x1d;
  // String constant reference
  local_c = (char *)FUN_10a8_054e();
  if (CONCAT22(in_DX,local_c) == 0) {
    ppppuStack_a = (undefined2 ****)0x15b6;
    iVar2 = FUN_1120_029c();
  }
  else {
    local_10 = &local_10;
    pcStack_e = (char *)unaff_SS;
    local_c = (char *)((ulong)lVar3 >> 0x10);
    ppppuStack_a = local_10;
    iVar2 = FUN_1050_1696(param_1,param_2,param_3,param_4,param_5,param_6);
    pppppuVar1 = (undefined2 *****)CONCAT22(pcStack_e,local_10);
    if (iVar2 == 0) {
      pcVar4 = (char *)CONCAT22(ppppuStack_a,local_c);
      for (; local_10 = (undefined2 ****)pppppuVar1, 1 < (long)pppppuVar1;
          pppppuVar1 = pppppuVar1 + -1) {
        local_12 = *pcVar4;
        uVar5 = (undefined2)((ulong)pcVar4 >> 0x10);
        if (local_12 < 'a') {
          if (local_12 < 'A') {
            local_12 = local_12 + -0x30;
          }
          else {
            local_12 = local_12 + -0x37;
          }
        }
        else {
          local_12 = local_12 + -0x57;
        }
        *param_7 = local_12 << 4;
        local_12 = *(char *)CONCAT22(uVar5,(char *)pcVar4 + 1);
        pcVar4 = (char *)CONCAT22(uVar5,(char *)pcVar4 + 2);
        if (local_12 < 'a') {
          if (local_12 < 'A') {
            local_12 = local_12 + -0x30;
          }
          else {
            local_12 = local_12 + -0x37;
          }
        }
        else {
          local_12 = local_12 + -0x57;
        }
        *param_7 = *param_7 + local_12;
        param_7 = (char *)CONCAT22(param_7._2_2_,(char *)param_7 + 1);
        *param_9 = *param_9 + 1;
      }
    }
    ppppuStack_a = (undefined2 ****)local_c;
    local_c = (char *)0x1050;
    pcStack_e = (char *)s_UseResFile_emulation_passed_refN_1150_1586 + 0x24;
    // String constant reference
    FUN_1120_0833();
  }
  return iVar2;
}



