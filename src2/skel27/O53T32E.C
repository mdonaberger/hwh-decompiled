/*
 * O53T32E.C - MAIN16.DLL ord-53 band-ladder TU-E (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder).  DATA TU for
 * vendor piece M-data2: run2 [0x1887,0x18c3) (60 B), byte truth
 * src2/skel27/O53_1732.ASM.  Same -zRSEG53C class as O53T32D; the
 * payload is byte-identical to run1, only the two st5 targets
 * differ: ->53:1887 (&O53T2_q1, this run's head) and ->53:189f
 * (&O53T2_q3, the third DD site).  Slot law CLOSED as in O53T32D:
 * WORD-static address casts at LEDATA 0x32/0x3a (the boot-1
 * `void far * far` spelling was exiled to a BCC FAR_DATA segment).
 * q4 public (non-static): fn3 (O53T32C)
 * references &O53T2_q4 as its pair seg-slot target (53:18ad).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908 */
extern void far O4_294a(void);      /* 4:294a */

typedef struct { void far *h; BYTE b[6]; }  O53T_R1;
typedef struct { void far *h; BYTE b[10]; } O53T_R2;

O53T_R1 O53T2_q1  = { (void far *)O4_2908,
                      { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00 } };
O53T_R2 O53T2_q2  = { (void far *)O4_294a,
                      { 0x94, 0x00, 0x06, 0x00, 0x00, 0x00,
                        0x00, 0x00, 0x00, 0x00 } };
O53T_R2 O53T2_q3  = { (void far *)O4_294a,
                      { 0xb4, 0x00, 0x06, 0x00, 0x00, 0x00,
                        0x00, 0x00, 0x00, 0x00 } };
BYTE O53T2_q4[12] = { 0x00, 0x00, 0x00, 0x00, 0xd0, 0xff,
                      0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD O53T2_s5a = (unsigned)&O53T2_q1;             /* st5 slot ->1887 */
BYTE O53T2_q5[6]  = { 0x06, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD O53T2_s5b = (unsigned)&O53T2_q3;             /* st5 slot ->189f */
