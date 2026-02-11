/* Function: FUN_1120_1bae at 1120:1bae */

undefined2 __cdecl16far FUN_1120_1bae(undefined4 param_1)

{
  undefined2 uVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = GETDC(0x1000,0);
  uVar3 = 2;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  GETSYSTEMPALETTEENTRIES
            ((char *)s_AppEventMessage_1150_11da + 6,(int)param_1 + 4,uVar2,
             *(undefined2 *)((int)param_1 + 2),0);
  RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,uVar1);
  return uVar3;
}


