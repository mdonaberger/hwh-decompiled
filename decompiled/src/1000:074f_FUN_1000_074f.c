/* Function: FUN_1000_074f at 1000:074f */

void __cdecl16near FUN_1000_074f(double *param_1,uint param_2)

{
  unkbyte10 in_ST0;
  longdouble in_ST1;
  
  if ((param_2 & 4) == 0) {
    if ((param_2 & 8) == 0) {
      FUN_1000_01a4(DAT_1150_3f1a,in_ST0,0);
      *(float *)param_1 = (float)in_ST1;
    }
    else {
      *(unkbyte10 *)param_1 = in_ST0;
    }
  }
  else {
    FUN_1000_01a4(DAT_1150_3ea6,in_ST0,1);
    *param_1 = (double)in_ST1;
  }
  return;
}


