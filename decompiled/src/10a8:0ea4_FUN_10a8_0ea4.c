/* Function: FUN_10a8_0ea4 at 10a8:0ea4 */

uint __cdecl16far FUN_10a8_0ea4(undefined4 param_1,undefined2 param_2,undefined1 *param_3)

{
  undefined4 *puVar1;
  byte extraout_AH;
  undefined2 in_DX;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar1 = (undefined4 *)FUN_10c0_1302((int)param_1,(int)((ulong)param_1 >> 0x10),param_2);
  if ((undefined4 *)CONCAT22(in_DX,puVar1) != (undefined4 *)0x0) {
    FUN_1120_103c(*(undefined2 *)(long)(int)(**(byte **)CONCAT22(in_DX,puVar1) + 1),
                  *(undefined2 *)(**(byte **)CONCAT22(in_DX,puVar1) + 3),(undefined1 *)param_3,
                  param_3._2_2_);
    return (uint)CONCAT31((uint3)extraout_AH,1);
  }
  *param_3 = 0;
  return (uint)puVar1 & 0xff00;
}


