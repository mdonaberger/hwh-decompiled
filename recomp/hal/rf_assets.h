/* rf_assets.h — Mac Resource Fork (.RF), Im08, snd, clut, PackBits, Mac Roman,
 * and .wmo movie codecs for Asset Explorer (R-06) and Mod VFS (R-10). */
#ifndef HWH_RF_ASSETS_H
#define HWH_RF_ASSETS_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    uint8_t r, g, b;
} hwh_rgb_t;

typedef struct {
    char type_code[5];      /* 4-char FourCC + NUL, e.g. "Im08", "snd ", "TEXT" */
    int16_t id;
    char name[128];         /* UTF-8 decoded name (or decimal ID if unnamed) */
    uint32_t data_offset;   /* byte offset in file where payload begins */
    uint32_t data_len;      /* byte length of payload */
} hwh_rf_entry_t;

typedef struct {
    char path[512];
    uint8_t *buf;
    size_t size;
    hwh_rf_entry_t *entries;
    int count;
} hwh_rf_file_t;

/* Open & parse a Mac Resource Fork (.RF). Caller frees via hwh_rf_close(). */
int  hwh_rf_open(const char *path, hwh_rf_file_t *out);
void hwh_rf_close(hwh_rf_file_t *rf);
const hwh_rf_entry_t *hwh_rf_find(const hwh_rf_file_t *rf, const char *type4, int16_t id);

/* Patch/replace or add a single resource in a .RF file and write to dst_path
 * (non-destructive overlay copy; src_path is never modified). */
typedef struct {
    char type_code[5];
    int16_t id;
    char name[128];
    const uint8_t *data;
    uint32_t data_len;
} hwh_rf_patch_t;

int hwh_rf_write_patched(const char *src_path, const char *dst_path,
                         const hwh_rf_patch_t *patches, int npatches);

/* Realized 256-color palette (clut 999 from MAIN.RF + FUN_10f8_05e4 realization). */
int  hwh_rf_load_clut(const char *rf_path, int16_t clut_id, hwh_rgb_t out_pal[256]);
void hwh_palette_realize(const hwh_rgb_t raw_clut[256], hwh_rgb_t out_realized[256]);
int  hwh_rf_master_palette(hwh_rgb_t out_realized[256]); /* locates MAIN.RF automatically */

/* PackBits codecs */
size_t hwh_packbits_decompress(const uint8_t *src, size_t src_len,
                               uint8_t *dst, size_t dst_cap);
uint8_t *hwh_packbits_compress(const uint8_t *src, size_t src_len, size_t *out_len);

/* Im08 sprite / background codec */
typedef struct {
    int16_t anchor_x, anchor_y;
    int width, height;
    uint8_t *indices;       /* width * height realized palette indices (255 = transparent) */
    uint8_t *rgba;          /* width * height * 4 RGBA bytes */
} hwh_im08_t;

int  hwh_im08_decode(const uint8_t *data, size_t len, const hwh_rgb_t pal[256], hwh_im08_t *out);
void hwh_im08_free(hwh_im08_t *img);
/* Encode RGBA image (quantizing to realized clut 999, PackBits + QuickDraw mask) -> Im08 blob */
uint8_t *hwh_im08_encode_rgba(const uint8_t *rgba, int w, int h,
                              int16_t anchor_x, int16_t anchor_y,
                              const hwh_rgb_t pal[256], size_t *out_len);

/* Mac snd resource codec + WAV helpers */
typedef struct {
    uint32_t sample_rate;
    uint16_t channels;
    uint16_t bits_per_sample;
    uint8_t *pcm;           /* little-endian PCM (16-bit signed or 8-bit unsigned) */
    size_t pcm_len;
} hwh_snd_t;

int  hwh_snd_decode(const uint8_t *data, size_t len, hwh_snd_t *out);
void hwh_snd_free(hwh_snd_t *s);
int  hwh_wav_write(const char *path, const hwh_snd_t *s);
int  hwh_wav_read(const char *path, hwh_snd_t *out);
/* Write a FLAC file (subset: fixed predictors, 16-bit) — a lossless export. */
int  hwh_flac_write(const char *path, const hwh_snd_t *s);
/* Resample arbitrary PCM to 22,254 Hz mono and encode as Mac snd format 1 */
uint8_t *hwh_snd_encode_pcm(const hwh_snd_t *in_pcm, int target_bits, size_t *out_len);

/* Mac Roman <-> UTF-8 and text resources */
size_t hwh_mac_roman_to_utf8(const uint8_t *src, size_t len, char *dst, size_t dst_cap);
size_t hwh_utf8_to_mac_roman(const char *src, uint8_t *dst, size_t dst_cap);
char  *hwh_text_resource_decode(const char *type4, const uint8_t *data, size_t len);
uint8_t *hwh_text_resource_encode(const char *type4, const char *utf8_text, size_t *out_len);

/* .wmo intro/cutscene movie container (HEAD / BMAP / WAVE / STOP) */
typedef struct {
    int frame_count;
    int wave_chunk_count;
    int width, height;      /* 640 x 480 */
    uint32_t sample_rate;   /* 22254 */
    uint8_t **frames_rgb;   /* array of frame_count RGB24 640x480 frames */
    int16_t *pcm;           /* concatenated 16-bit LE mono PCM audio */
    size_t pcm_samples;
} hwh_wmo_t;

int  hwh_wmo_decode(const char *path, const hwh_rgb_t pal[256], hwh_wmo_t *out);
void hwh_wmo_free(hwh_wmo_t *wmo);
int  hwh_wmo_encode(const char *out_path, const uint8_t * const *frames_rgba,
                    int frame_count, int w, int h,
                    const int16_t *pcm, size_t pcm_samples, uint32_t sample_rate,
                    const hwh_rgb_t pal[256]);

#ifdef __cplusplus
}
#endif

#endif /* HWH_RF_ASSETS_H */
