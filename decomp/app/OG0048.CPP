/*
 * OG0048.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x0048 - the MenuEntryInit
 * trio + the 54-B reset (fns 0-3) - EH cell 0x2c14 (the ord43 TU's
 * cell: this segment's TU and ord43's SHARE the EH cell)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin
 * (17498 B, NE file off 0x69600, 610 fixups), base 0x11580000.
 *
 * BYTE-IDENTITY: fns 0-2 are the Z-trio twin ([0x0048,0x00de) head
 * TWIN of the 26-placement family; [0x011a,0x019d) + [0x01d9,0x025c)
 * Z2/Z3 twins; registration args ax = ord44:0x0000, bx = ord44:0x002a;
 * per-fn blocks [0x00de,0x011a)/[0x019d,0x01d9) md5 341d1577
 * TRIO-BLK60). Render = the PROVEN GA0048/ZX0048 trio render
 * verbatim. EH band (-Vf, no -Vs).
 *
 * fn3 [0x025c,0x0292) 54 B - the reset (zero-frame):
 *   this->[+0x92] = 1 (0x0270); this->[+0x7f] = 0 (0x0279);
 *   Gate2401(this, 1) push-cs NEAR 0x0288 (e8 76 21 -> 0x2401, the
 *   nop 0x0286 pad) add sp,6.
 *
 * RUN [0x0292,0x02ea) 88 B (6 fixups, md5 5d45af08): NEW EH module
 *   block serving fn4 (precedes it per the ord-25 convention).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

class MenuEntry {
public:
    MenuEntry(void far *entry);              /* = EntryInit10 */
    MenuEntry() {}                           /* empty inline */
    ~MenuEntry();                            /* arms the EH tracking */
private:
    BYTE _body[0x10];
};

extern void  far EntryInit10(void far *fresh, void far *entry);
                             /* seg34:0x0fa8 */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c - (this, 2) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */

void far * far MenuEntryInitM1(void far *node, void far *src,
                               void far *key);
void far * far MenuEntryInitM2(void far *node, void far *list,
                               void far *key);
void far * far MenuEntryInitM3(void far *node, void far *dead,
                               void far *key);
void far Gate2401(void far *this_, WORD v);   /* fn 0x2401 (OM22E2) */

/* ord44:0x0048 - Z1 (the trio-head twin; EH cell 0x2c14). */
void far * far MenuEntryInitM1(void far *node, void far *src,
                               void far *key)
{
    LONG tally;                         /* [bp-0x16] += 4 at 0x00c6 */
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* ord44:0x011a - Z2 chained. */
void far * far MenuEntryInitM2(void far *node, void far *list,
                               void far *key)
{
    LONG tally;
    MenuEntry obj;
    register void far *r;

    MenuEntryInitM1(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* ord44:0x01d9 - Z3 key-alias. */
void far * far MenuEntryInitM3(void far *node, void far *dead,
                               void far *key)
{
    LONG tally;
    MenuEntry obj;
    register void far *r;

    MenuEntryInitM1(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* ord44:0x025c - the reset (decomp FUN_1158_025c). */
void far Reset44(void far *this_, WORD v)
{
    *(BYTE far *)((char far *)this_ + 0x92) = 1;       /* 0x0270 */
    *(BYTE far *)((char far *)this_ + 0x7f) = 0;       /* 0x0279 */
    Gate2401(this_, 1);                 /* 0x0288 NEAR add sp,6 */
}

/* The 88-B RUN [0x0292,0x02ea) is DATA (fn4's EH module block,
 * md5 5d45af08); no C body - cited for the census. */
