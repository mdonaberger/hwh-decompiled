/* Function: FUN_1118_01ad at 1118:01ad */

undefined2 __cdecl16far FUN_1118_01ad(undefined2 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined1 local_18e [380];
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined1 *puStack_c;
  
  FUN_1000_41cb();
  puStack_c = (undefined1 *)param_1;
  uStack_e = 0x1000;
  uStack_10 = 0x1cf;
  FUN_1118_009e();
  puStack_c = local_18e;
  uStack_e = 0x200;
  uStack_10 = 0x1000;
  uStack_12 = 0x1e6;
  iVar1 = OPENFILE();
  if (iVar1 == -1) {
    uVar2 = 0xffd5;
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}


