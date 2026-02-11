/* Function: FUN_1058_0000 at 1058:0000 */

void __cdecl16far FUN_1058_0000(void)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
                    /* Segment:    12
                       Offset:     00020200
                       Length:     1a25
                       Min Alloc:  1a25
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(char *)0x1314 != '\0') {
    *(undefined1 *)0x1314 = 0;
    FUN_1080_00f6();
    ((char *)s_ScanRgnRects_1150_1304)[0xf] = '\x01';
  }
  return;
}


