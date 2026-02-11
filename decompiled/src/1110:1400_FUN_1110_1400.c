/* Function: FUN_1110_1400 at 1110:1400 */

undefined2 __cdecl16far FUN_1110_1400(undefined2 param_1)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  *(undefined1 *)0x8c54 = 1;
  if (*(char *)0x8c56 == '\0') {
    *(undefined1 *)0x8c55 = 1;
    SETCAPTURE(0x1000,param_1);
    *(undefined1 *)0x8c56 = 1;
    return 1;
  }
  return 0;
}


