/* font_mac.h — the recomp's system fonts (the system's faces and the
 * outlines in fonts/), rasterized with CoreText. */
#ifndef HWH_FONT_MAC_H
#define HWH_FONT_MAC_H
#include <stdint.h>

typedef struct hwh_font hwh_font_t;

/* Open (or reuse) a font: the engine's requested face name, the LOGFONT
 * height (negative = character height in px, positive = cell height),
 * weight (400 regular … 800 extra-bold) and the italic / underline flags.
 * Returns NULL when no face can be loaded. */
hwh_font_t *hwh_font_open(const char *face, int lf_height, int weight,
                          int italic, int underline);

/* Metrics in whole pixels (the Win16 TEXTMETRIC sense). */
void hwh_font_metrics(const hwh_font_t *f, int *height, int *ascent, int *descent,
                      int *ext_leading, int *ave_char_w, int *max_char_w);

/* The pen's total for `len` bytes of text, in 1/16 px. */
long hwh_font_pen16(const hwh_font_t *f, const uint8_t *text, int len);

/* The same, in whole pixels. */
int hwh_font_extent(const hwh_font_t *f, const uint8_t *text, int len);

/* Rasterize `len` bytes of text at the top-left of `mask` (1 = ink,
 * `stride` bytes per row, room for extent × height). Returns the advance
 * width in pixels. */
int hwh_font_draw(const hwh_font_t *f, const uint8_t *text, int len,
                  uint8_t *mask, int stride);

#endif /* HWH_FONT_MAC_H */
