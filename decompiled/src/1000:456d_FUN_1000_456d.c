/* Function: FUN_1000_456d at 1000:456d */

void __cdecl16far FUN_1000_456d(void)

{
  int iVar1;
  
  iVar1 = GLOBALHANDLE();
  if (iVar1 != 0) {
    GLOBALUNLOCK((char *)s_AppEventMessage_1150_11da + 6,iVar1,iVar1);
    GLOBALFREE((char *)s_AppEventMessage_1150_11da + 6);
  }
  return;
}


