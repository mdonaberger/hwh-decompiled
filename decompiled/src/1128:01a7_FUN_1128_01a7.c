/* Function: FUN_1128_01a7 at 1128:01a7 */

void __cdecl16far
FUN_1128_01a7(int *param_1,undefined4 *param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  ulong uVar1;
  undefined2 uVar2;
  char *pcVar3;
  undefined2 unaff_SS;
  undefined1 local_c24 [3076];
  undefined2 uStack_20;
  char *pcStack_1e;
  int *piStack_1c;
  undefined2 uStack_1a;
  undefined4 *puStack_18;
  char *pcStack_16;
  char *pcStack_14;
  char *pcStack_12;
  int *piStack_10;
  undefined2 ****local_c;
  
  pcVar3 = (char *)0x1000;
  FUN_1000_41cb();
  if ((**(int **)param_1 == 0x7fff) || (*(int *)*param_2 == 0x7fff)) {
    if ((**(int **)param_1 == 0x7fff) && (*(int *)*param_2 == 0x7fff)) {
      _local_c = (undefined2 *****)0x0;
      piStack_10 = (int *)0x0;
      pcStack_12 = (char *)0x1000;
      pcStack_14 = (char *)0x2ce;
      uVar2 = CREATERECTRGN();
      uVar1 = (ulong)_local_c >> 0x10;
      _local_c = (undefined2 *****)CONCAT22((int)uVar1,uVar2);
      piStack_10 = (int *)*(undefined2 *)((int)*param_2 + 10);
      pcStack_12 = (char *)param_5;
      pcStack_14 = (char *)s_AppEventMessage_1150_11da + 6;
      pcStack_16 = (char *)0x2eb;
      COMBINERGN();
      piStack_10 = (int *)param_4;
      pcStack_12 = (char *)param_3;
      pcStack_14 = (char *)s_AppEventMessage_1150_11da + 6;
      pcStack_16 = (char *)0x2f6;
      FUN_1128_0106();
    }
    else {
      _local_c = (undefined2 *****)CONCAT22(param_4,param_3);
      piStack_10 = (int *)0x307;
      FUN_1128_00ac();
      switch(param_5) {
      case 1:
      case 2:
        _local_c = (undefined2 *****)CONCAT22(unaff_SS,&local_c);
        piStack_10 = (int *)(*param_1 + 2);
        pcStack_14 = (char *)(*param_1 + 2);
        pcStack_12 = (char *)((int *)param_1)[1];
        pcStack_16 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
        pcVar3 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
        puStack_18 = (undefined4 *)0x35e;
        FUN_1118_0de0();
        break;
      case 3:
      case 4:
      case 5:
        _local_c = (undefined2 *****)CONCAT22(unaff_SS,&local_c);
        piStack_10 = (int *)(*param_1 + 2);
        pcStack_12 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
        pcVar3 = (char *)0x1000;
        pcStack_14 = (char *)0x334;
        FUN_1000_480f();
      }
      _local_c = (undefined2 *****)CONCAT22(unaff_SS,&local_c);
      piStack_10 = (int *)param_3;
      pcStack_14 = (char *)0x373;
      pcStack_12 = pcVar3;
      FUN_1128_0432();
    }
  }
  else {
    switch(param_5) {
    case 1:
      _local_c = (undefined2 *****)0x60c;
      piStack_10 = (int *)local_c24;
      pcStack_12 = (char *)param_4;
      pcStack_14 = (char *)param_3;
      pcStack_16 = (char *)param_2._2_2_;
      puStack_18 = (undefined4 *)param_2;
      uStack_1a = param_1._2_2_;
      piStack_1c = (int *)param_1;
      pcStack_1e = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
      uStack_20 = 0x277;
      FUN_10d0_0655();
      break;
    case 2:
      _local_c = (undefined2 *****)0x60c;
      piStack_10 = (int *)local_c24;
      pcStack_12 = (char *)param_4;
      pcStack_14 = (char *)param_3;
      pcStack_16 = (char *)param_2._2_2_;
      puStack_18 = (undefined4 *)param_2;
      uStack_1a = param_1._2_2_;
      piStack_1c = (int *)param_1;
      pcStack_1e = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
      uStack_20 = 0x29f;
      FUN_10d0_06d1();
      break;
    case 3:
      _local_c = (undefined2 *****)0x60c;
      piStack_10 = (int *)local_c24;
      pcStack_12 = (char *)param_4;
      pcStack_14 = (char *)param_3;
      pcStack_16 = (char *)param_2._2_2_;
      puStack_18 = (undefined4 *)param_2;
      uStack_1a = param_1._2_2_;
      piStack_1c = (int *)param_1;
      pcStack_1e = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
      uStack_20 = 0x24f;
      FUN_10d0_0617();
      break;
    case 4:
      _local_c = (undefined2 *****)0x60c;
      piStack_10 = (int *)local_c24;
      pcStack_12 = (char *)param_4;
      pcStack_14 = (char *)param_3;
      pcStack_16 = (char *)param_2._2_2_;
      puStack_18 = (undefined4 *)param_2;
      uStack_1a = param_1._2_2_;
      piStack_1c = (int *)param_1;
      pcStack_1e = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
      uStack_20 = 0x227;
      FUN_10d0_0693();
      break;
    case 5:
      _local_c = (undefined2 *****)CONCAT22(param_4,param_3);
      piStack_10 = (int *)param_1;
      pcStack_12 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
      pcStack_14 = (char *)0x1fe;
      FUN_10d0_070f();
    }
  }
  return;
}


