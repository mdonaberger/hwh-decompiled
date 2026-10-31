/* DGDDS.CPP — ord-43 block-1 TU-B: the Theatrix-Net string pool 0x01CA..0x06F9
   (HH16-ONLY) plus its two far pointers (0x06FA/0x06FE -> DGDDT.CPP pool).
   Pool bytes measured from iso_extract/HH16.EXE ord 43; md5 below. The literal
   is 1327 chars; the implicit NUL lands on byte 1327 = block 0x06F9 exactly. */
extern char dgDdePool2[];                       /* DGDDT.CPP, block 0x0702 */

char dgDdePool1[1328] = "config3\000browser\000c:\\WorldNet\\netscape.exe\000theatnet.ini\000c:\\WorldNet\\netscape.exe\000c:\\Progra~1\\WorldNet\\Program\\netscape.exe\000tolsetup\000Unable to run setup dialog.\000Theatrix Net Setup\000Set-up allows you to change the browser that you use to access the Theatrix Web page. To go on-line you will need an account with an internet service provider,  a World Wide Web browser, a modem and a phone line.\012\012For your convienience, this CD includes everything that you need to sign up for AT&T WorldNet Service and the Netscape browser. If you have not already installed AT&T WorldNet Service, run the installer for this product and choose yes when you are asked if you wish to install AT&T WorldNet Service.\012\012This software will work with all major Web browsers. To set up or change your browser software, click on the Change Browser button. When you have selected your browser, click OK.\000If you have access to the internet from your computer you can reach the Theatrix web site from inside this product. Click Change Browser to identify the location of your web browser.\000Web Browser specified does not exist.\000Theatrix Net Setup\000config3\000browser\000theatnet.ini\000Program Files (*.exe)\000*.exe\000All Files (*.*)\000*.*\000\000\000Select a Web Browser\000exe\000Theatrix On-Line Set-Up\000\000TheatrixDDEWndClass\000TheatrixDDEWndClass\000WWW_OpenURL\000WWW_OpenURL\000\"%s\",,0xFFFFFFFF,0\000 \000\000\000";

static char far *dgDdeP3 = dgDdePool2;          /* -> block 0x0702 "WWW_OpenURL"  */
static char far *dgDdeP4 = dgDdePool2 + 12;     /* -> block 0x070E "WWW_Activate" */
/* pool1 md5(block bytes) = d04550c0238157faa1ff0160a1dc9e59 */
