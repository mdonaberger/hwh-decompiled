/* Function: FUN_1058_025b at 1058:025b */

void __cdecl16far FUN_1058_025b(void)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (((char *)s_ScanRgnRects_1150_1304)[0xe] == '\0') {
    *(undefined1 *)0x1314 = 1;
  }
  else {
    ((char *)s_ScanRgnRects_1150_1304)[0xe] = '\0';
  }
  return;
}


