/*
 * NV0AAC.CPP - MAIN16.DLL gid 0x1160 ord 45 @ 0x0aac - the SECOND
 * MenuEntryInit trio (fns 19-21), placement in the import segment's
 * second TU - EH cell 0x2c66 (the fns 19-28 TU cell; registration
 * args ax = ord45:0x0a64, bx = the fn's own EH block)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord45.bin,
 * base 0x11600000.
 *
 * BYTE-IDENTITY: the Z-trio bytes - head [0x0aac,0x0b42) 150 B is
 * the trio-head twin (TWIN row: the 26-placement family); Z2
 * [0x0b7e,0x0c01) 131 B is the CHAINED variant (TextListInit(&obj,
 * list) 4-word + near-call Z1 add sp,0xc); Z3 [0x0c3d,0x0cc0) 131 B
 * is the KEY-ALIAS variant (TextListInit(&obj, key) 4-word push -
 * NOTE: BOTH Z2/Z3 push FOUR words here (key pair + list/key pair),
 * unlike the ord-37 pair's 6-word/4-word split). Render = the PROVEN
 * GA0048 trio render verbatim (class MenuEntry + EntryInit10/
 * EntryQuery/EntryRelease/TextListInit externs).
 *
 * EH DGROUP cell 0x2c66; per-fn EH blocks: [0x0a64,0x0a8e) precedes
 * Z1 (the run [0x0a63,0x0aac) 73 B md5 34f956a8 =ord26@0x10db
 * family = the head + blk60 twin), [0x0b68,0x0b7e) and
 * [0x0c27,0x0c3d) are the two blk60 runs (md5 341d1577, the
 * TRIO-BLK60 twin).
 *
 * fn19 [0x0aac,0x0b42) 150 B - Z1 (frame 0x2e; state ladder
 *   6/0xe/0x16/0xe; EntryInit10 0x0ada, EntryQuery 0x0af2,
 *   EntryInit10 0x0b02, EntryRelease(2) 0x0b1e; tally += 4 word
 *   add/adc 0x0b2a; park [bp-0x30] -> ss:[0x14] 0x0b35).
 * fn20 [0x0b7e,0x0c01) 131 B - Z2 chained (registration block
 *   ord45:0x0b68; TextListInit 0x0bb2; MenuEntryInitZ1 push-cs NEAR
 *   0x0bc2 (e8 e7 fe -> 0x0aac) add sp,0xc; EntryRelease(2) 0x0bdd;
 *   state 6 tail).
 * fn21 [0x0c3d,0x0cc0) 131 B - Z3 key-alias (registration block
 *   ord45:0x0c27; TextListInit(key) 0x0c6b; MenuEntryInitZ1 push-cs
 *   NEAR 0x0c81 (e8 28 fe -> 0x0aac) add sp,0xc; EntryRelease(2)
 *   0x0c9c; state 6 tail).
 *
 * RUN [0x0cc0,0x0d24) 100 B (8 fixups, md5 d549001e): the SECOND
 *   TU's EH module block serving fn22 (precedes it per the ord-25
 *   convention; NEW block, joins the f36_scan corpus).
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

void far * far MenuEntryInitZ1(void far *node, void far *src,
                               void far *key);
void far * far MenuEntryInitZ2(void far *node, void far *list,
                               void far *key);
void far * far MenuEntryInitZ3(void far *node, void far *dead,
                               void far *key);

/* ord45:0x0aac - Z1 (the trio-head twin; EH cell 0x2c66). */
void far * far MenuEntryInitZ1(void far *node, void far *src,
                               void far *key)
{
    LONG tally;                         /* [bp-0x16] += 4 at 0x0b2a */
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* ord45:0x0b7e - Z2 chained (hoisted-key form; the 4-word push). */
void far * far MenuEntryInitZ2(void far *node, void far *list,
                               void far *key)
{
    LONG tally;
    MenuEntry obj;
    register void far *r;

    MenuEntryInitZ1(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* ord45:0x0c3d - Z3 key-alias (dead middle arg; the GA01D9 FLAG). */
void far * far MenuEntryInitZ3(void far *node, void far *dead,
                               void far *key)
{
    LONG tally;
    MenuEntry obj;
    register void far *r;

    MenuEntryInitZ1(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* The 100-B RUN [0x0cc0,0x0d24) is DATA (fn22's EH module block,
 * md5 d549001e); no C body - cited for the census. */
