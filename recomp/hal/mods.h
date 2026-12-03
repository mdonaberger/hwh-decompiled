/* mods.h — R-10: the exhaustive mod framework's core (pure C, std-only).
 *
 * A mod is a folder (or a `.hwhmod` ZIP / zstd archive, installed into one)
 * holding `mod.toml` or `mod.json`:
 *
 *   id, name, author, version, min_engine_version, priority, dependencies[],
 *   categories[], cover
 *   [[override]] container, type, id, file   — replace one resource (file: a
 *                                               raw resource blob, or a .png an
 *                                               image decoder turns into Im08)
 *   [[allocate]] container, type, count, name — add NEW resources: free ids
 *                                               are assigned and recorded in
 *                                               <compose>/allocations.json as
 *                                               "<mod>/<name>[i]" = {container,type,id}
 *   [[script]]   op, steps, expand            — a guarded extended opcode:
 *                                               `<< op a0 a1 … >>` in a play's
 *                                               chunk expands to standard
 *                                               opcodes (category 14)
 *
 * Layered resolution (highest first): composed containers (.RF merges) →
 * each enabled mod's folder (file-level: fonts/, *.ini, *.wmo, *.hhi) →
 * Original Hollywood (1995) pack → base game. All through hwh_vfs_add_mount. */
#ifndef HWH_MODS_H
#define HWH_MODS_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define HWH_MOD_MAX_DEPS 16
#define HWH_MOD_MAX_CATS 24
#define HWH_MOD_MAX_OVR 512
#define HWH_MOD_MAX_ALLOC 64
#define HWH_MOD_MAX_RULES 64

typedef struct {
    char container[64];
    char type[5];
    int id;
    char file[512];
} hwh_mod_override_t;

typedef struct {
    char container[64];
    char type[5];
    int count;
    char name[64];
    char files[32][256];    /* optional explicit per-index sources (else <name>_<i>.bin|.png) */
    int nfiles;
} hwh_mod_alloc_t;

typedef struct {
    int op;
    int steps;              /* 1 = one expansion; >1 = {x},{y} interpolate over steps */
    char expand[256];       /* template: {0}..{7} = the opcode's args, {x} {y} = interpolated */
} hwh_mod_script_t;

typedef struct {
    char id[64], name[128], author[64], version[32], min_engine[32], cover[256];
    char dir[512];
    int priority;
    char deps[HWH_MOD_MAX_DEPS][64]; int ndeps;
    char categories[HWH_MOD_MAX_CATS][32]; int ncats;
    hwh_mod_override_t ovr[HWH_MOD_MAX_OVR]; int novr;
    hwh_mod_alloc_t alloc[HWH_MOD_MAX_ALLOC]; int nalloc;
    hwh_mod_script_t rules[HWH_MOD_MAX_RULES]; int nrules;
} hwh_mod_t;

/* Discover mods under each dir (folders with a manifest; `.hwhmod` archives
 * are installed in place as siblings first). Caller frees *out. Count, or <0. */
int  hwh_mods_scan(const char *const *dirs, int ndirs, hwh_mod_t **out, int *count);

/* Parse one mod folder's manifest. 0 = ok, -1 = no manifest, -2 = malformed. */
int  hwh_mod_parse_manifest(const char *dir, hwh_mod_t *m);

/* Install a .hwhmod (zip, or zstd with magic 28 B5 2F FD) into mods_dir. */
int  hwh_mod_install_archive(const char *archive, const char *mods_dir, char *out_dir, size_t cap);

/* Order mods by the enabled id list (first = highest), check dependencies and
 * detect conflicts. Writes a human-readable report; returns # problems. */
int  hwh_mods_check(const hwh_mod_t *mods, int n, const char *const *enabled, int n_enabled,
                    char *report, size_t cap);

/* Compose enabled mods into out_dir: merged .RF containers, allocations.json,
 * and plays with guarded opcodes expanded. Returns #containers composed, <0 on error. */
int  hwh_mods_compose(const hwh_mod_t *ordered, int n, const char *out_dir, char *report, size_t cap);

/* The whole chain: scan → order → check → compose → mount. Returns # problems
 * (compose still proceeds for the non-conflicting mods). */
int  hwh_mods_apply(const char *mods_dir, const char *const *enabled, int n_enabled,
                    const char *compose_dir, char *report, size_t cap);

/* Boot-time application from HWH_MODS_ENABLED / HWH_MODS_DIR (see mods.c). */
int  hwh_mods_boot(void);

/* Export a play plus the given mods (and a bundle.json load order) as one .hwhmod. */
int  hwh_mods_export_bundle(const char *play_path, const hwh_mod_t *mods, int n, const char *out_path);

/* Expand `<< op args >>` occurrences per the rules, in place. Returns # expanded. */
int  hwh_mod_script_expand(char *chunk, size_t cap, const hwh_mod_script_t *rules, int n);

/* Optional PNG (or other image) → RGBA decoder for .png overrides; set by the UI layer. */
typedef int (*hwh_mod_image_decoder_fn)(const char *path, uint8_t **rgba, int *w, int *h);
void hwh_mods_set_image_decoder(hwh_mod_image_decoder_fn fn);

int  hwh_mods_self_test(void);

#ifdef __cplusplus
}
#endif

#endif /* HWH_MODS_H */
