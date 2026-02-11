/* Function: FUN_1098_0e39 at 1098:0e39 */

void __cdecl16far FUN_1098_0e39(int *param_1,int *param_2)

{
  int iVar1;
  int unaff_SS;
  int *local_c;
  int **local_a;
  
  FUN_1000_41cb();
  if ((*param_1 == 0) && (((int *)param_1)[10] != 0)) {
    iVar1 = ((int *)param_1)[10];
    local_a = &local_c;
    local_c = (int *)0x1000;
    GETCLIENTRECT();
    ((int *)param_2)[1] = (int)local_c;
    ((int *)param_2)[3] = unaff_SS;
    *param_2 = (int)local_a;
    ((int *)param_2)[2] = iVar1;
    local_a = (int **)(int *)param_2;
    local_c = param_1._2_2_;
    FUN_1098_1192((int *)param_1);
    local_a = (int **)((int *)param_2 + 2);
    local_c = param_1._2_2_;
    FUN_1098_1192((int *)param_1);
  }
  else {
    local_c = (int *)param_1 + 6;
    local_a = (int **)param_1._2_2_;
    FUN_1000_480f();
  }
  return;
}


