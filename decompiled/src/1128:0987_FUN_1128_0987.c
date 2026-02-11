/* Function: FUN_1128_0987 at 1128:0987 */

void __cdecl16far FUN_1128_0987(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  char *pcVar3;
  
  pcVar3 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  CREATEWINDOW(0x1000,param_2,param_3,*(undefined2 *)0x3c1c,0,0,puVar1[3],puVar1[2],puVar1[1],
               *param_1,*(undefined4 *)(puVar1 + 4),(char *)s_Untitled_1150_3c32,unaff_SS,
               (char *)s_Mac_Window_1150_3c1e,unaff_SS,pcVar3);
  return;
}


