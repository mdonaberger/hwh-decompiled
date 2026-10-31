# Proven OMF emission forms — 454 kit OBJs walked

Derived from the boot-proven cached build objects (session-26 method: expectations come from proven member OBJs, not speculation). `n` = total rows across the kit.

| # | loc | fixdata | F | F' | P | T | frame datum | n | first seen | example |
|---|-----|---------|---|----|---|---|-------------|---|------------|---------|
| 1 | pointer32 | 0x56 | 5 | 0 | 1 | extidx | no | 2847 | C0D.OBJ | `02 ext 'LOCALINIT'` |
| 2 | base16 | 0x14 | 1 | 0 | 0 | segidx | yes | 249 | EXIT.OBJ | `02 segidx 02` |
| 3 | offset16 | 0x56 | 5 | 0 | 1 | extidx | no | 138 | ATOL.OBJ | `01 ext '__ctype'` |
| 4 | offset16 | 0x14 | 1 | 0 | 0 | segidx | yes | 102 | ATEXIT.OBJ | `02 segidx 02` |
| 5 | pointer32 | 0x54 | 5 | 0 | 1 | segidx | no | 101 | DG1F8BT.OBJ | `01 segidx 01` |
| 6 | offset16 | 0x46 | 4 | 0 | 1 | extidx | no | 94 | O48F3N.OBJ | `07 ext 'FIWRQQ'` |
| 7 | pointer32 | 0x14 | 1 | 0 | 0 | segidx | yes | 48 | PERROR.OBJ | `02 segidx 02` |
| 8 | offset16 | 0x16 | 1 | 0 | 0 | extidx | yes | 26 | EXIT.OBJ | `02 ext '__atexitcnt'` |
| 9 | base16 | 0x54 | 5 | 0 | 1 | segidx | no | 26 | EXT27.OBJ | `c0 segidx c0` |
| 10 | pointer32 | 0x06 | 0 | 0 | 0 | extidx | yes | 22 | DT27.OBJ | `01 ext '@MenuEntryDtor$qnvus'` |
| 11 | offset16 | 0x54 | 5 | 0 | 1 | segidx | no | 21 | C0D.OBJ | `05 segidx 05` |
| 12 | base16 | 0x55 | 5 | 0 | 1 | ext+disp | no | 7 | C0D.OBJ | `01 ext 'LIBMAIN'` |
| 13 | pointer32 | 0x16 | 1 | 0 | 0 | extidx | yes | 4 | DGDDE.OBJ | `01 ext '_dgDdePool1'` |
| 14 | offset16 | 0x06 | 0 | 0 | 0 | extidx | yes | 3 | S1FPSCAN.OBJ | `04 ext '__LDTRUNC'` |
| 15 | offset32 | 0x56 | 5 | 0 | 1 | extidx | no | 2 | S1FPINIT.OBJ | `01 ext '__FPMATH'` |
| 16 | base16 | 0x56 | 5 | 0 | 1 | extidx | no | 2 | S1FPINIT.OBJ | `01 ext '__FPMATH'` |

Walker self-check: zero parse errors across 454 modules — the Borland dialect decode is complete for the kit.
