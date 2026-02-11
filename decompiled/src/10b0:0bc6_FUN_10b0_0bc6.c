/* Function: FUN_10b0_0bc6 at 10b0:0bc6 */

undefined2 __cdecl16far FUN_10b0_0bc6(void)

{
  char cVar1;
  undefined2 unaff_SS;
  undefined1 local_28 [24];
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined1 *puStack_c;
  
  FUN_1000_41cb();
  puStack_c = (undefined1 *)0x1000;
  uStack_e = 0xbeb;
  cVar1 = FUN_10b0_0abe();
  if (cVar1 != '\0') {
    puStack_c = local_28;
    uStack_e = 0x1000;
    uStack_10 = 0xbff;
    unaff_SS = FUN_10b0_08ab();
  }
  return unaff_SS;
}


