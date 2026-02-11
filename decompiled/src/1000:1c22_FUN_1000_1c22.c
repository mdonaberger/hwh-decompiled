/* Function: FUN_1000_1c22 at 1000:1c22 */

undefined4 * __cdecl16far FUN_1000_1c22(void)

{
  undefined2 *puVar1;
  undefined2 unaff_SS;
  
  DAT_1150_410c = (undefined2 *)CONCAT22(unaff_SS,(undefined2 *)0x10);
  puVar1 = DAT_1150_410c;
  DAT_1150_4114 = (undefined2 *)CONCAT22(unaff_SS,(undefined2 *)0x16);
  DAT_1150_4110 = (undefined2 *)CONCAT22(unaff_SS,(undefined2 *)0x14);
  *(undefined2 *)0x12 = 0;
  *puVar1 = 0;
  puVar1 = DAT_1150_4114;
  ((undefined2 *)DAT_1150_4114)[1] = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  *puVar1 = 0x3fce;
  *DAT_1150_4110 = 0xffff;
  *(undefined2 *)0x1a = 0xfeed;
  return (undefined4 *)&DAT_1150_410c;
}


