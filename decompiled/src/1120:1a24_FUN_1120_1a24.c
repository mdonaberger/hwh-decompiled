/* Function: FUN_1120_1a24 at 1120:1a24 */

undefined2 * __cdecl16far FUN_1120_1a24(int param_1)

{
  undefined2 *puVar1;
  undefined2 in_DX;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar1 = (undefined2 *)FUN_10a8_054e((long)param_1 * 4 + 8);
  if ((undefined2 *)CONCAT22(in_DX,puVar1) != (undefined2 *)0x0) {
    *(undefined2 *)CONCAT22(in_DX,puVar1) = 0x300;
    puVar1[1] = param_1;
  }
  return puVar1;
}


