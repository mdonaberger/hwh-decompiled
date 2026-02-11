/* Function: FUN_1098_03ad at 1098:03ad */

void __cdecl16far
FUN_1098_03ad(undefined2 param_1,undefined2 param_2,undefined2 param_3,long param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int unaff_BP;
  undefined2 unaff_SS;
  char cVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_4 != 0) {
    FUN_10a8_06c8();
  }
  *(undefined2 *)0x14a0 = param_3;
  if (*(long *)0x14a2 != 0) {
    FUN_1120_162f();
  }
  *(long *)0x14a2 = param_4;
  if (param_4 != 0) {
    FUN_1098_015b();
    cVar3 = '\x04';
    uVar1 = GETDC();
    if (cVar3 == '\0') {
      FUN_1050_19ba((char *)s_AdjustColorTable_indicates_ctbl_a_1150_14b0);
    }
    FUN_10f8_05e4((undefined2)param_4,param_4._2_2_,0x6358);
    *(undefined1 *)0x6358 = 0xff;
    *(undefined1 *)0x6457 = 0;
    uVar2 = FUN_1120_1f68((undefined2)param_4,param_4._2_2_,1,0);
    DELETEOBJECT((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8,uVar2);
    RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,uVar1);
  }
  return;
}


