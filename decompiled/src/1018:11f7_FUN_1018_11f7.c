/* Function: FUN_1018_11f7 at 1018:11f7 */

undefined4 * __cdecl16far
FUN_1018_11f7(uint param_1,undefined4 *param_2,long param_3,int param_4,int param_5,
             undefined2 param_6,undefined2 param_7)

{
  char cVar1;
  int unaff_BP;
  int unaff_SS;
  undefined4 *puVar2;
  int iVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_2 == (undefined4 *)0x0) {
    param_2 = (undefined4 *)CONCAT22(unaff_SS,(undefined4 *)0xf76);
  }
  param_2 = (undefined4 *)*param_2;
  do {
    iVar3 = (int)((ulong)param_2 >> 0x10);
    puVar2 = (undefined4 *)param_2;
    if ((iVar3 == unaff_SS) && (puVar2 == (undefined4 *)0xf76)) {
      return (undefined4 *)0x0;
    }
    if ((((((param_1 & 2) == 0) || (puVar2[3] == param_3)) &&
         ((((param_1 & 1) == 0 || (puVar2[3] == 0)) || (puVar2[3] == param_3)))) &&
        (((param_1 & 4) == 0 ||
         ((*(int *)(puVar2 + 4) <= param_4 && (param_4 <= *(int *)((int)puVar2 + 0x12))))))) &&
       (((param_1 & 8) == 0 ||
        ((*(int *)(puVar2 + 4) == param_4 && (*(int *)((int)puVar2 + 0x12) == param_5)))))) {
      if ((param_1 & 0x10) == 0) {
LAB_1018_12b4:
        return (undefined4 *)param_2;
      }
      cVar1 = FUN_1018_11a4(*(undefined2 *)(puVar2 + 2),*(undefined2 *)((int)puVar2 + 10),param_6,
                            param_7);
      if (cVar1 != '\0') goto LAB_1018_12b4;
    }
    param_2 = (undefined4 *)*param_2;
  } while( true );
}


