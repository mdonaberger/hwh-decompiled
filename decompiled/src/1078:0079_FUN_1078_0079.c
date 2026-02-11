/* Function: FUN_1078_0079 at 1078:0079 */

void __cdecl16far FUN_1078_0079(void)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x6160 != 0) {
    FUN_1120_0833(*(undefined2 *)0x6160,*(undefined2 *)0x6162);
    *(undefined4 *)0x6160 = 0;
  }
  if (*(long *)0x615c != 0) {
    if (*(long *)((int)*(undefined4 *)0x615c + 4) != 0) {
      uVar2 = (undefined2)((ulong)*(undefined4 *)0x615c >> 0x10);
      iVar1 = (int)*(undefined4 *)0x615c;
      FUN_10f8_1888(*(undefined2 *)(iVar1 + 4),*(undefined2 *)(iVar1 + 6));
    }
    FUN_1120_0833(*(undefined2 *)0x615c,*(undefined2 *)0x615e);
    *(undefined4 *)0x615c = 0;
  }
  return;
}


