/* Function: FUN_10e8_0000 at 10e8:0000 */

int * __cdecl16far FUN_10e8_0000(int param_1)

{
  int *piVar1;
  undefined2 in_DX;
  int unaff_BP;
  
                    /* Segment:    30
                       Offset:     00052a00
                       Length:     0993
                       Min Alloc:  0993
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  piVar1 = (int *)FUN_10a8_060b(param_1 * 4 + 6,0);
  if ((int *)CONCAT22(in_DX,piVar1) != (int *)0x0) {
    *(int *)CONCAT22(in_DX,piVar1) = param_1;
  }
  return piVar1;
}


