/* Function: FUN_1000_1994 at 1000:1994 */

int __cdecl16far FUN_1000_1994(int param_1)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  
  iVar2 = DAT_1150_4124;
  iVar3 = DAT_1150_410a;
  uVar1 = DAT_1150_4108;
  DAT_1150_4124 = DAT_1150_4124 + param_1;
  DAT_1150_4108 = FUN_1000_1827();
  if (DAT_1150_4108 == 0 && DAT_1150_410a == 0) {
    iVar3 = 0;
  }
  else {
    FUN_1000_120a(DAT_1150_4108,DAT_1150_410a,uVar1,iVar3,iVar2 * 6);
    FUN_1000_189a(uVar1,iVar3);
    iVar3 = DAT_1150_4108 + iVar2 * 6;
  }
  return iVar3;
}


