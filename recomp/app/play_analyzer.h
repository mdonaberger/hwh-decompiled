/* play_analyzer.h — R-05: 'Analyze This Play' native AppKit analytics modal
 * + headless JSON/Markdown/TXT exporter for automated testing. */
#ifndef HWH_PLAY_ANALYZER_H
#define HWH_PLAY_ANALYZER_H

#ifdef __cplusplus
extern "C" {
#endif

/* Open the native 'Analyze This Play' analytics window for `hhi_path`
 * (if NULL or empty, opens the currently loaded play or prompts the user). */
void hwh_app_show_play_analyzer(const char *hhi_path);

/* Headless export for CLI/tests: fmt = "json" | "md" | "txt". Returns 0 on success. */
int hwh_play_analyze_export(const char *hhi_path, const char *out_path, const char *fmt);

#ifdef __cplusplus
}
#endif

#endif /* HWH_PLAY_ANALYZER_H */
