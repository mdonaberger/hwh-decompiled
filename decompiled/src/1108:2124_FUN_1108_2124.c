/* Function: FUN_1108_2124 at 1108:2124 */

void __cdecl16far FUN_1108_2124(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  uVar3 = *(undefined2 *)*(undefined4 *)(iVar1 + 8);
  SHOWWINDOW(0x1000,0);
  DESTROYWINDOW((char *)s_AppEventMessage_1150_11da + 6,
                *(undefined2 *)((int)*(undefined4 *)(iVar1 + 8) + 2),uVar3);
  *(undefined2 *)((int)*(undefined4 *)(iVar1 + 8) + 2) = 0;
  FUN_1080_05e7(iVar1,uVar2);
  DESTROYWINDOW(0x1080,*(undefined2 *)*(undefined4 *)(iVar1 + 8));
  *(undefined2 *)0x3306 = 0;
  *(undefined2 *)*(undefined4 *)(iVar1 + 8) = 0;
  if (*(int *)((char *)s_blt_db_window_class_1150_330a + 0x14) != 0) {
    DELETEOBJECT((char *)s_AppEventMessage_1150_11da + 6,
                 *(undefined2 *)((char *)s_blt_db_window_class_1150_330a + 0x14));
  }
  ((char *)s_blt_db_window_class_1150_330a + 0x14)[0] = '\0';
  ((char *)s_blt_db_window_class_1150_330a + 0x14)[1] = '\0';
  return;
}


