/* _NFILE.H - kit override for the RTL8 corridor builds (rtl8-corridors
   2026-10-22, org run 20261022-2100). The stock C:\BORLAND\INCLUDE header
   (the 6.5 drop) hard-defines _NFILE_ to 20 with no #ifndef guard, which is
   exactly how the prebuilt CWL.LIB got __nfile = 14 00 (=20). The target
   MAIN16.DLL's RTL8 DLL build used _NFILE_ = 50 (32 00 at ord-57
   [0x43fc,0x43fe)). This copy honors a command-line -D_NFILE_=50 and only
   then falls back to the stock defaults, so the FILES/FILES2 RSPs
   (-ID:\SKEL27\INC;C:\BORLAND\INCLUDE) resolve THIS header first and the
   define sticks. Gate: FILES2.OBJ _DATA[0:2] must be 32 00 (corridor_gate).
*/

#ifndef ___NFILE_H
#define ___NFILE_H

#if !defined(__FLAT__)

#ifndef _NFILE_
#define _NFILE_ 20
#endif

#else

#ifndef _NFILE_
#define _NFILE_ 40
#endif

#endif

#endif
