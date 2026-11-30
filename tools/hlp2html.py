#!/usr/bin/env python3
"""hlp2html.py — a Windows 3.1 help file (WinHelp, HC31) as one HTML page.

The engine's Help menu calls WinHelp on HOLLYWD.HLP. The port has no WinHelp,
and on Windows the help was a program of its own anyway, so the port opens the
help as a page in the user's browser. This converts the file once:

    python3 tools/hlp2html.py hollywd.hlp > recomp/app/hollywd-help.html

Every topic is a <section id="tN">, N the topic's TOPICPOS; a jump is a link
to its topic's section. The format is the one HELPDECO documents ("Windows
Help File Format", helpdeco/doc/html). What is read is what HC31 writes
uncompressed — the directory's B+ tree, |SYSTEM, |FONT, |CONTEXT and the
topic links of |TOPIC with their text records and formatting commands. LZ77
topic blocks, phrase tables, Windows 3.0 records, tables, pictures and jumps
into other help files are not read (HOLLYWD.HLP has none) and stop the run.

Measured on HOLLYWD.HLP (2026-11-30): a TOPICPOS counts 16K per topic block
whatever the block size (the blocks' own FirstTopicLink: 12, 16396, 33005 …),
and a TOPICOFFSET is block * 32768 + the characters before it in that block:
each of the 45 |CONTEXT offsets lands on a topic's first record.
"""
import struct
import sys
from html import escape
HLP_MAGIC = 0x00035F3F
TOPICPOS_UNIT = 16384            # bytes of TOPICPOS per topic block, measured
OFFSET_BLOCK = 32768             # a TOPICOFFSET's block stride


# ── compressed integers of the topic records ──
def cushort(b, o):
    v = b[o]
    if v & 1:
        return (v >> 1) + 128 * b[o + 1], o + 2
    return v >> 1, o + 1


def cshort(b, o):
    v = b[o]
    if v & 1:
        return (v >> 1) + 128 * b[o + 1] - 16384, o + 2
    return (v >> 1) - 64, o + 1


def clong(b, o):
    v = struct.unpack_from('<H', b, o)[0]
    if v & 1:
        return (v >> 1) + 32768 * struct.unpack_from('<H', b, o + 2)[0], o + 4
    return v >> 1, o + 2


def btree(data, base, keyfmt, valfmt):
    """every (key, value) of one of the file's B+ trees, in key order; the
    tree starts at `base` in `data` (keyfmt None: the directory, whose leaves
    hold a name and a file offset)"""
    pagesize = struct.unpack_from('<H', data, base + 4)[0]
    root = struct.unpack_from('<H', data, base + 26)[0]
    levels = struct.unpack_from('<H', data, base + 32)[0]

    def page(n):
        o = base + 38 + n * pagesize
        nent, prev = struct.unpack_from('<hh', data, o + 2)
        nxt = struct.unpack_from('<h', data, o + 6)[0]
        return o + 8, nent, prev, nxt

    n = root
    for _ in range(levels - 1):
        n = page(n)[2]
    out = []
    while n != -1:
        o, nent, prev, nxt = page(n)
        for _ in range(nent):
            if keyfmt is None:                 # the directory: STRINGZ name, long offset
                e = data.index(b'\0', o)
                out.append((data[o:e].decode('latin1'), struct.unpack_from('<i', data, e + 1)[0]))
                o = e + 5
            else:
                out.append((struct.unpack_from(keyfmt, data, o)[0],
                            struct.unpack_from(valfmt, data, o + struct.calcsize(keyfmt))[0]))
                o += struct.calcsize(keyfmt) + struct.calcsize(valfmt)
        n = nxt
    return out


class Help:
    def __init__(self, path):
        b = self.b = open(path, 'rb').read()
        magic, dstart, self.first_free, self.size = struct.unpack_from('<IIII', b, 0)
        if magic != HLP_MAGIC:
            raise SystemExit('%s: not a help file (magic %08X)' % (path, magic))
        self.files = {}
        for name, off in btree(b, dstart + 9, None, None):
            used = struct.unpack_from('<I', b, off + 4)[0]
            self.files[name] = b[off + 9:off + 9 + used]
        s = self.files['|SYSTEM']
        self.minor, self.major, self.gendate, self.flags = struct.unpack_from('<HHIH', s, 2)
        if self.minor > 16 and self.flags & 12:
            raise SystemExit('LZ77-compressed topic blocks are not read (flags %X)' % self.flags)
        if self.minor > 16 and ('|Phrases' in self.files or '|PhrIndex' in self.files):
            raise SystemExit('phrase-compressed text is not read')
        self.blocksize = 2048 if self.minor <= 16 else 4096
        self.title, self.contents = '', 0
        if self.minor <= 16:
            self.title = s[14:].split(b'\0')[0].decode('latin1')
        else:
            o = 12
            while o + 4 <= len(s):
                rt, ds = struct.unpack_from('<HH', s, o)
                if rt == 1:
                    self.title = s[o + 4:o + 4 + ds].split(b'\0')[0].decode('latin1')
                if rt == 3:
                    self.contents = struct.unpack_from('<I', s, o + 4)[0]
                o += 4 + ds
        self.topic = self.files['|TOPIC']
        self.context = dict(btree(self.files['|CONTEXT'], 0, '<I', '<I'))
        self.ctxomap = {}
        m = self.files.get('|CTXOMAP', b'')
        for i in range(struct.unpack_from('<H', m, 0)[0] if len(m) >= 2 else 0):
            k, v = struct.unpack_from('<II', m, 2 + 8 * i)
            self.ctxomap[k] = v
        self.fonts = self.read_fonts(self.files['|FONT'])
        self.topics = []            # (header TOPICPOS, title, macros, [record indexes])
        self.records = []           # (TOPICPOS, block, chars before it in its block, topic index, paragraphs)
        self.read_topics()

    def read_fonts(self, f):
        nfaces, ndesc, faces_off, desc_off = struct.unpack_from('<HHHH', f, 0)
        flen = (desc_off - faces_off) // max(nfaces, 1)
        faces = [f[faces_off + i * flen:faces_off + (i + 1) * flen].split(b'\0')[0].decode('latin1')
                 for i in range(nfaces)]
        fonts = []
        for i in range(ndesc):
            attr, halfpoints, family, face = struct.unpack_from('<BBHH', f, desc_off + i * 11)
            fonts.append({'bold': bool(attr & 1), 'italic': bool(attr & 2), 'underline': bool(attr & 4),
                          'points': halfpoints / 2.0, 'face': faces[face] if face < len(faces) else ''})
        return fonts

    # the topic data: blocks of `blocksize` bytes, each behind a 12-byte header
    def read(self, pos, n):
        bn, off = (pos - 12) // TOPICPOS_UNIT, (pos - 12) % TOPICPOS_UNIT
        out = bytearray()
        while len(out) < n and bn * self.blocksize + 12 < len(self.topic):
            d = self.topic[bn * self.blocksize + 12:min((bn + 1) * self.blocksize, len(self.topic))]
            out += d[off:off + (n - len(out))]
            bn, off = bn + 1, 0
        return bytes(out)

    def links(self):
        """every TOPICLINK: (TOPICPOS, DataLen2, NextBlock, RecordType, LinkData1, LinkData2)"""
        pos = 12
        while 12 <= pos < 0xFFFFFFFF and (pos - 12) // TOPICPOS_UNIT * self.blocksize + 12 < len(self.topic):
            h = self.read(pos, 21)
            if len(h) < 21:
                break
            bs, dl2, prev, nxt, dl1 = struct.unpack_from('<IIIII', h, 0)
            if bs < 21 or dl1 < 21:
                break
            rest = self.read(pos + 21, bs - 21)
            yield pos, dl2, nxt, h[20], rest[:dl1 - 21], rest[dl1 - 21:]
            pos = nxt

    def read_topics(self):
        chars = {}
        for pos, dl2, nxt, rt, d1, d2 in self.links():
            bn = (pos - 12) // TOPICPOS_UNIT
            if rt == 2:                          # topic header: LinkData2 is title, then macros
                title, _, macros = d2.partition(b'\0')
                self.topics.append((pos, title.decode('cp1252', 'replace'),
                                    [m.decode('cp1252', 'replace') for m in macros.split(b'\0') if m], []))
                continue
            if rt != 0x20:
                raise SystemExit('topic record type %d @%d is not read (tables, pictures: not needed for this file)'
                                 % (rt, pos))
            length, paragraphs = self.paragraphs(d1, d2)
            start = chars.get(bn, 0)
            chars[bn] = start + length
            self.topics[-1][3].append(len(self.records))
            self.records.append((pos, bn, start, len(self.topics) - 1, paragraphs))

    def paragraphs(self, d1, d2):
        """a text record as (its length in characters, [(paragraph info, [runs])]);
        a run is (text, formatting), formatting = {'font': index | None, 'hot': None | (kind, target)}"""
        o = 0
        tsize, o = clong(d1, o)
        tlen, o = cushort(d1, o)
        pos2 = 0
        out, para = [], []
        fmt = {'font': None, 'hot': None}

        def string():
            nonlocal pos2
            e = d2.find(b'\0', pos2)
            if e < 0:
                e = len(d2)                  # the record's last string may end with the data
            s = d2[pos2:e]
            pos2 = e + 1
            return s.decode('cp1252', 'replace')

        while o < len(d1):
            info = {'center': False, 'right': False, 'left': 0, 'first': 0}
            ident, bits = struct.unpack_from('<HH', d1, o + 2)
            o += 6
            if bits & 0x0001:
                _, o = clong(d1, o)
            for bit, key in ((0x0002, 'above'), (0x0004, 'below'), (0x0008, 'lines'),
                             (0x0010, 'left'), (0x0020, 'right'), (0x0040, 'first')):
                if bits & bit:
                    info[key], o = cshort(d1, o)
            if bits & 0x0100:                   # border: flags byte, short width
                o += 3
            if bits & 0x0200:                   # tab stops
                nt, o = cshort(d1, o)
                for _ in range(nt):
                    t, o = cushort(d1, o)
                    if t & 0x4000:
                        _, o = cushort(d1, o)
            info['center'], info['right'] = bool(bits & 0x0800), bool(bits & 0x0400)
            while True:
                s = string()
                if s:
                    para.append((s, dict(fmt)))
                if o >= len(d1):
                    break
                c = d1[o]
                o += 1
                if c == 0xFF:                   # end of character formatting
                    break
                if c == 0x80:                   # font
                    fmt['font'] = struct.unpack_from('<h', d1, o)[0]
                    o += 2
                elif c == 0x81:                 # line break
                    para.append(('\n', dict(fmt)))
                elif c == 0x82:                 # end of paragraph
                    out.append((info, para))
                    para = []
                elif c == 0x83:                 # tab
                    para.append(('\t', dict(fmt)))
                elif c in (0x86, 0x87, 0x88):
                    raise SystemExit('pictures are not read (a topic record holds one)')
                elif c == 0x89:                 # end of hotspot
                    fmt['hot'] = None
                elif c == 0x8B:                 # non-break space
                    para.append(('\u00a0', dict(fmt)))
                elif c in (0xC8, 0xCC):         # macro hotspot, with and without the font change
                    ln = struct.unpack_from('<h', d1, o)[0]
                    fmt['hot'] = ('macro', d1[o + 2:o + ln - 1].decode('cp1252', 'replace'))
                    o += ln
                elif c in (0xE0, 0xE1, 0xE2, 0xE3, 0xE6, 0xE7):
                    target = struct.unpack_from('<I', d1, o)[0]      # E2/E3/E6/E7: a context id's hash
                    o += 4
                    if c != 0xE0 and c != 0xE1:
                        target = self.context.get(target)
                    fmt['hot'] = ('popup' if c in (0xE0, 0xE2, 0xE6) else 'jump', target)
                elif 0xEA <= c <= 0xEF:
                    raise SystemExit('jumps into another help file are not read')
                else:
                    raise SystemExit('formatting command %02X is not read' % c)
        return tlen, out

    def topic_anchor(self, offset):
        """the section id of the topic a TOPICOFFSET points into, or None"""
        bn, want = offset // OFFSET_BLOCK, offset % OFFSET_BLOCK
        hit = None
        for r in self.records:
            if r[1] == bn and r[2] <= want:
                hit = r
        return 't%d' % self.topics[hit[3]][0] if hit else None


FACES = {'helv': 'Helvetica, Arial, sans-serif', 'helvetica': 'Helvetica, Arial, sans-serif',
         'arial': 'Arial, Helvetica, sans-serif', 'tms rmn': '"Times New Roman", Times, serif',
         'times new roman': '"Times New Roman", Times, serif', 'geneva': 'Geneva, Verdana, sans-serif'}


def render(h):
    contents = h.topic_anchor(h.contents) or ('t%d' % h.topics[0][0] if h.topics else '')
    out = ['<!DOCTYPE html>',
           '<!-- Generated by tools/hlp2html.py from hollywd.hlp: do not edit. -->',
           '<meta charset="utf-8">',
           '<title>%s</title>' % escape(h.title),
           '<style>',
           'body{margin:0;background:#fff;color:#000;font:10pt Helvetica,Arial,sans-serif}',
           '.bar{position:sticky;top:0;background:#eee;border-bottom:1px solid #999;padding:6px 12px}',
           '.bar a{margin-right:16px;color:#000}',
           'section{padding:12px 24px}',
           'p{margin:0 0 8pt 0}',
           'a.jump{color:#008000;text-decoration:underline}',
           'a.macro{color:#008000;text-decoration:underline}',
           '</style>',
           '<div class="bar"><a href="#%s">Contents</a>'
           '<a href="#" onclick="history.back();return false">Back</a>'
           '<span style="margin-left:24px;color:#555">%s</span></div>' % (contents, escape(h.title))]
    for hpos, title, macros, recs in h.topics:
        out.append('<section id="t%d">' % hpos)
        for ri in recs:
            for info, para in h.records[ri][4]:
                if not para:
                    continue
                style = []
                if info.get('left'):
                    style.append('margin-left:%gpt' % (info['left'] / 2.0))
                if info.get('first'):
                    style.append('text-indent:%gpt' % (info['first'] / 2.0))
                if info['center']:
                    style.append('text-align:center')
                if info['right']:
                    style.append('text-align:right')
                out.append('<p%s>' % (' style="%s"' % escape(''.join(style)) if style else ''))
                open_css = None
                for text, fmt in para:
                    f = h.fonts[fmt['font']] if fmt.get('font') is not None and 0 <= fmt['font'] < len(h.fonts) else None
                    if fmt.get('hot'):
                        kind, target = fmt['hot']
                        if kind == 'macro':
                            out.append('<a class="macro" title="%s">%s</a>' % (escape(str(target)), escape(text)))
                        else:
                            anchor = h.topic_anchor(target) if target is not None else None
                            out.append('<a class="jump%s" href="#%s">%s</a>' % (
                                ' popup' if kind == 'popup' else '', anchor or '', escape(text)))
                        continue
                    css = ''
                    if f:
                        if f['bold']:
                            css += 'font-weight:bold;'
                        if f['italic']:
                            css += 'font-style:italic;'
                        if f['underline']:
                            css += 'text-decoration:underline;'
                        if f['points']:
                            css += 'font-size:%gpt;' % f['points']
                        if f['face']:
                            css += 'font-family:%s;' % FACES.get(f['face'].strip().lower(), 'sans-serif')
                    if css != open_css:
                        if open_css is not None:
                            out.append('</span>')
                        out.append('<span style="%s">' % escape(css) if css else '')
                        open_css = css
                    out.append(escape(text).replace('\n', '<br>').replace('\t', '&nbsp;&nbsp;&nbsp;&nbsp;'))
                if open_css is not None:
                    out.append('</span>')
                out.append('</p>')
        out.append('</section>')
    return '\n'.join(out)


if __name__ == '__main__':
    if len(sys.argv) != 2:
        raise SystemExit(__doc__)
    sys.stdout.write(render(Help(sys.argv[1])) + '\n')
