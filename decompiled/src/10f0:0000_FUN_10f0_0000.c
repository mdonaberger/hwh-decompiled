/* Function: FUN_10f0_0000 at 10f0:0000 */

void __cdecl16far FUN_10f0_0000(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  undefined2 unaff_CS;
  int unaff_SS;
  int local_c;
  int local_a;
  int *local_8;
  
  _local_8 = CONCAT22(unaff_CS,0x12);
                    /* Segment:    31
                       Offset:     00053800
                       Length:     6b82
                       Min Alloc:  6b82
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb();
  _local_8 = 0x1e45c;
  local_a = 0x1000;
  local_c = 0x1d;
  uVar1 = FUN_10a8_060b();
  *(undefined2 *)0x884c = in_DX;
  *(undefined2 *)0x884a = uVar1;
  *(int *)0x8894 = unaff_SS;
  *(undefined2 *)0x8892 = 0x884e;
  *(int *)0x8898 = unaff_SS;
  *(undefined2 *)0x8896 = 0x884e;
  local_8 = &local_c;
  local_a = *(int *)0x62d4;
  local_c = *(int *)0x62d2;
  FUN_1098_0e39();
  _local_8 = (long)(((unaff_SS - local_a) * 8 + 0x1f) / 0x20 << 2) * (long)((int)local_8 - local_c);
  local_a = 0x1098;
  local_c = 0x81;
  FUN_10f0_09c8();
  return;
}


