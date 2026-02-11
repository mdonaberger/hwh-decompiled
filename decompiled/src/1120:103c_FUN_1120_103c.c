/* Function: FUN_1120_103c at 1120:103c */

void __cdecl16far FUN_1120_103c(undefined1 *param_1,undefined1 *param_2,long param_3)

{
  long lVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  uint uVar5;
  int unaff_BP;
  bool bVar6;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined1 *local_c;
  undefined1 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  local_8 = (undefined1 *)param_1;
  local_c = (undefined1 *)param_2;
  if ((((ulong)param_1 & 0xffff) + param_3 < 0x10000) &&
     (((ulong)param_2 & 0xffff) + param_3 < 0x10000)) {
    FUN_1000_148f();
  }
  else {
    local_14 = param_1;
    puVar3 = local_14;
    local_18 = param_2;
    puVar2 = local_18;
    local_1c = param_3;
    lVar1 = local_1c;
    local_18._2_2_ = (uint)((ulong)param_2 >> 0x10);
    local_14._2_2_ = (uint)((ulong)param_1 >> 0x10);
    local_1c._0_2_ = (uint)param_3;
    local_1c._2_2_ = (int)((ulong)param_3 >> 0x10);
    local_1c = lVar1;
    if ((local_18._2_2_ < local_14._2_2_) ||
       ((local_18._2_2_ <= local_14._2_2_ && (local_c <= local_8)))) {
      puVar4 = local_c + (uint)local_1c;
      local_18._2_2_ =
           (local_1c._2_2_ + (uint)CARRY2((uint)local_1c,(uint)local_c)) * 0x100 + local_18._2_2_;
      bVar6 = local_18._2_2_ != local_14._2_2_;
      if ((local_14._2_2_ <= local_18._2_2_) &&
         ((local_18 = puVar2, local_14 = puVar3, bVar6 || (local_8 < puVar4)))) {
        while (local_1c != 0) {
          *local_18 = *local_14;
          local_14 = (undefined1 *)
                     CONCAT22(local_14._2_2_ +
                              (uint)((undefined1 *)0xfffe < (undefined1 *)local_14) * 0x100,
                              (undefined1 *)local_14 + 1);
          local_18 = (undefined1 *)
                     CONCAT22(local_18._2_2_ +
                              (uint)((undefined1 *)0xfffe < (undefined1 *)local_18) * 0x100,
                              (undefined1 *)local_18 + 1);
          local_1c = local_1c + -1;
        }
        return;
      }
    }
    else {
      uVar5 = (local_1c._2_2_ + (uint)CARRY2((uint)local_1c,(uint)local_8)) * 0x100 + local_14._2_2_
      ;
      if ((local_18._2_2_ <= uVar5) &&
         ((local_18._2_2_ < uVar5 || (local_c < local_8 + (uint)local_1c)))) {
        local_14 = (undefined1 *)
                   CONCAT22(local_14._2_2_ +
                            (local_1c._2_2_ + (uint)CARRY2((uint)local_8,(uint)local_1c)) * 0x100,
                            local_8 + (uint)local_1c);
        local_18 = (undefined1 *)
                   CONCAT22(local_18._2_2_ +
                            (local_1c._2_2_ + (uint)CARRY2((uint)local_c,(uint)local_1c)) * 0x100,
                            local_c + (uint)local_1c);
        while (local_1c != 0) {
          local_18 = (undefined1 *)
                     CONCAT22(local_18._2_2_ +
                              (uint)((undefined1 *)local_18 == (undefined1 *)0x0) * -0x100,
                              (undefined1 *)local_18 + -1);
          local_14 = (undefined1 *)
                     CONCAT22(local_14._2_2_ +
                              (uint)((undefined1 *)local_14 == (undefined1 *)0x0) * -0x100,
                              (undefined1 *)local_14 + -1);
          *local_18 = *local_14;
          local_1c = local_1c + -1;
        }
        return;
      }
    }
    HMEMCPY();
  }
  return;
}


