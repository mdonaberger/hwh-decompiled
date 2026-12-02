/* play_analyzer.mm — R-05: Native AppKit 'Analyze This Play' Analytics Modal.
 *
 * Implements all 5 analytics tabs modeled on hhi-reader/hhi-viewer.html:
 *   1. Overview & Metadata
 *   2. Cast & Speaking Breakdown (sortable NSTableView across all 13 metrics)
 *   3. Scene, Shot & Pacing Timeline
 *   4. Assets & Diagnostics (deduped snd IDs, actors/scenes, <<17>> overrides, Map:, warnings)
 *   5. Color-Coded Screenplay View + one-click Export (JSON / Markdown / TXT)
 */
#import <AppKit/AppKit.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

#include "play_analyzer.h"
#include "app_shell.h"

#include <algorithm>
#include <cctype>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <vector>

extern "C" {
const char *hwh_current_play_path(void);
}

namespace {

struct HhiChar {
    int slot = 0;
    std::string name;
    int gender = 0;       /* 1=Male, 2=Female */
    int body_id = 0;
    int voice_id = 0;
    int pose_group = 0;
    int flags = 0;        /* v100 character/voice flag */
    int role_id = 0;
    /* Analytics */
    int lines = 0;
    int words = 0;
    double est_sec = 0.0;
    int poses_actions = 0;
    int onstage_lines = 0;
    int offstage_lines = 0;
    std::map<int, int> moods;
};

struct HhiMapSlot {
    int offset = 0;
    int length = 0;
    int char_id = 0;
    int slot_type = 0;    /* 1=Char, 2=Chunk, 4=Sentinel */
};

struct HhiPronOverride {
    std::string surface;
    std::string replacement;
};

struct HhiEvent {
    int index = 0;
    int opcode = 0;
    int scene_id = 0;
    int char_id = -1;
    std::string kind;
    std::string summary;
    std::string text;     /* spoken dialogue / title text */
    double est_time_s = 0.0;
};

struct HhiAnalysis {
    std::string path;
    int version = 0;
    size_t file_bytes = 0;
    size_t chunk_bytes = 0;
    int map_offset = 0;
    int map_length = 0;
    int initial_scene_id = 0;
    int num_chars_hdr = 0;

    int total_scenes = 0;
    int shot_count = 0;
    int title_count = 0;
    int beat_count = 0;
    int total_lines = 0;
    int total_words = 0;
    double est_duration_sec = 0.0;
    std::string title;

    std::vector<HhiChar> cast;
    std::vector<HhiMapSlot> map_slots;
    std::vector<HhiEvent> events;
    std::map<int, int> sound_counts;       /* snd ID -> usage count */
    std::set<int> scene_ids;
    std::set<int> body_ids;
    std::vector<HhiPronOverride> pron_overrides;
    std::vector<std::string> warnings;
};

static const char *role_name(int id) {
    static const char *roles[] = {
        "None", "Actor", "Artist", "Athlete", "Bully", "Class Clown", "Cool Kid",
        "Dreamer", "Genius", "Student", "Rebel", "Slacker", "Leader", "Musician",
        "Nerd", "Whiz Kid", "Principal", "Teacher", "Coach", "Scientist",
        "Detective", "Reporter", "Chef", "Doctor", "Alien", "Superhero", "Villain", "Sidekick"
    };
    if (id >= 0 && id < (int)(sizeof roles / sizeof roles[0])) return roles[id];
    return "Custom";
}

static const char *mood_name(int id) {
    static const char *moods[] = {
        "Neutral", "Happy", "Sad", "Angry", "Surprised", "Scared", "Silly",
        "Mischievous", "Bored", "Confused", "Excited", "Shy", "Proud", "Sneaky", "In Love"
    };
    if (id >= 0 && id < (int)(sizeof moods / sizeof moods[0])) return moods[id];
    return "Mood";
}

static std::string unescape_hhi(const std::string &s) {
    std::string out;
    out.reserve(s.size());
    for (size_t i = 0; i < s.size(); i++) {
        if (s[i] == '\\' && i + 1 < s.size()) {
            if (s[i + 1] == 's') { out.push_back(' '); i++; continue; }
            if (s[i + 1] == '0') { i++; continue; }
            if (s[i + 1] == 'r') { i++; continue; }
        }
        out.push_back(s[i]);
    }
    return out;
}

static std::string trim(const std::string &s) {
    size_t a = 0, b = s.size();
    while (a < b && (unsigned char)s[a] <= ' ') a++;
    while (b > a && (unsigned char)s[b - 1] <= ' ') b--;
    return s.substr(a, b - a);
}

static int count_words(const std::string &s) {
    int n = 0;
    bool in_w = false;
    for (unsigned char c : s) {
        if (std::isalnum(c) || c == '\'') {
            if (!in_w) { n++; in_w = true; }
        } else {
            in_w = false;
        }
    }
    return n;
}

static std::vector<int> parse_ints(const std::string &s) {
    std::vector<int> v;
    std::istringstream iss(s);
    std::string tok;
    while (iss >> tok) {
        char *end = nullptr;
        long val = std::strtol(tok.c_str(), &end, 10);
        if (end && *end == '\0') v.push_back((int)val);
    }
    return v;
}

static bool parse_char_line(const std::string &line, HhiChar &c) {
    if (line.rfind("Char:", 0) != 0) return false;
    std::string rest = trim(line.substr(5));
    size_t p1 = rest.find(' ');
    if (p1 == std::string::npos) return false;
    c.slot = std::atoi(rest.substr(0, p1).c_str());
    rest = trim(rest.substr(p1 + 1));
    size_t p2 = rest.find(' ');
    if (p2 == std::string::npos) return false;
    rest = trim(rest.substr(p2 + 1));
    size_t z = rest.find("\\0");
    std::string name_raw = (z == std::string::npos) ? rest : rest.substr(0, z);
    std::string tail = (z == std::string::npos) ? "" : rest.substr(z + 2);
    c.name = unescape_hhi(name_raw);
    auto nums = parse_ints(tail);
    auto gn = [&](size_t i) { return i < nums.size() ? nums[i] : 0; };
    c.gender     = gn(0);
    c.body_id    = gn(1);
    c.voice_id   = gn(2);
    c.pose_group = gn(3);
    c.flags      = gn(4);
    c.role_id    = gn(5);
    return true;
}

static std::vector<HhiMapSlot> parse_map_str(const std::string &s) {
    std::vector<HhiMapSlot> slots;
    size_t pos = 0;
    while ((pos = s.find("<<", pos)) != std::string::npos) {
        size_t end = s.find(">>", pos + 2);
        if (end == std::string::npos) break;
        auto nums = parse_ints(s.substr(pos + 2, end - pos - 2));
        if (nums.size() >= 4) {
            slots.push_back({nums[0], nums[1], nums[2], nums[3]});
        }
        pos = end + 2;
    }
    return slots;
}

static std::string char_name_of(const HhiAnalysis &a, int slot) {
    for (const auto &c : a.cast) if (c.slot == slot) return c.name;
    return "Slot #" + std::to_string(slot);
}

static HhiChar *find_char(HhiAnalysis &a, int slot) {
    for (auto &c : a.cast) if (c.slot == slot) return &c;
    return nullptr;
}

static bool analyze_hhi_file(const std::string &path, HhiAnalysis &a) {
    a = HhiAnalysis{};
    a.path = path;
    std::ifstream ifs(path, std::ios::binary);
    if (!ifs) return false;
    std::string raw((std::istreambuf_iterator<char>(ifs)), std::istreambuf_iterator<char>());
    if (raw.empty()) return false;
    a.file_bytes = raw.size();

    /* Header (128-byte fixed record; stop at NUL/CR/LF) */
    size_t hdr_end = 0;
    while (hdr_end < raw.size() && hdr_end < 128 && raw[hdr_end] != 0 && raw[hdr_end] != '\r' && raw[hdr_end] != '\n')
        hdr_end++;
    std::string hdr = raw.substr(0, hdr_end);
    if (hdr.rfind("Header:", 0) != 0) {
        a.warnings.push_back("Missing 'Header:' signature at byte 0");
        return false;
    }
    auto hnums = parse_ints(hdr.substr(7));
    auto gh = [&](size_t i) { return i < hnums.size() ? hnums[i] : 0; };
    a.version          = gh(0);
    a.map_offset       = gh(1);
    a.map_length       = gh(2);
    a.initial_scene_id = gh(3);
    a.num_chars_hdr    = gh(5);
    if (a.version != 100 && a.version != 110) {
        a.warnings.push_back("Unusual format version: " + std::to_string(a.version));
    }

    /* Active Map at Header.map_offset */
    if (a.map_offset > 0 && (size_t)a.map_offset < raw.size() && a.map_length > 4) {
        size_t take = std::min((size_t)a.map_length + 4, raw.size() - (size_t)a.map_offset);
        std::string ms = raw.substr((size_t)a.map_offset, take);
        size_t s0 = ms.find_first_not_of("\r\n");
        if (s0 != std::string::npos) ms = ms.substr(s0);
        if (ms.rfind("Map:", 0) == 0) a.map_slots = parse_map_str(ms);
    }
    if (a.map_slots.empty()) {
        size_t mp = raw.find("Map:");
        if (mp != std::string::npos) {
            size_t eol = raw.find('\n', mp);
            a.map_slots = parse_map_str(raw.substr(mp, eol == std::string::npos ? raw.size() - mp : eol - mp));
        }
    }

    /* Resolve Char: and Chunk: via active Map */
    std::string chunk_body;
    for (const auto &ms : a.map_slots) {
        if (ms.offset < 0 || ms.length <= 0 || (size_t)ms.offset >= raw.size()) continue;
        size_t take = std::min((size_t)ms.length + 2, raw.size() - (size_t)ms.offset);
        std::string rec = raw.substr((size_t)ms.offset, take);
        size_t s0 = rec.find_first_not_of("\r\n");
        if (s0 != std::string::npos) rec = rec.substr(s0);
        if (ms.slot_type == 1) {
            size_t eol = rec.find_first_of("\r\n");
            HhiChar c;
            if (parse_char_line(eol == std::string::npos ? rec : rec.substr(0, eol), c)) {
                a.cast.push_back(c);
                if (c.body_id > 0) a.body_ids.insert(c.body_id);
            }
        } else if (ms.slot_type == 2) {
            if (rec.rfind("Chunk:", 0) == 0) {
                std::string after = trim(rec.substr(6));
                size_t sp = after.find_first_of(" \t\r\n");
                if (sp != std::string::npos) after = after.substr(sp + 1);
                chunk_body += after;
                chunk_body += "\n";
            }
        }
    }
    if (a.cast.empty()) {
        std::istringstream iss(raw);
        std::string line;
        std::set<int> seen;
        while (std::getline(iss, line)) {
            if (!line.empty() && line.back() == '\r') line.pop_back();
            HhiChar c;
            if (parse_char_line(line, c) && seen.insert(c.slot).second) {
                a.cast.push_back(c);
                if (c.body_id > 0) a.body_ids.insert(c.body_id);
            }
        }
    }
    std::sort(a.cast.begin(), a.cast.end(), [](const HhiChar &x, const HhiChar &y) { return x.slot < y.slot; });
    if (chunk_body.empty()) {
        size_t cp = raw.find("Chunk: 0");
        if (cp != std::string::npos) {
            size_t end = raw.find("\nMap:", cp);
            chunk_body = raw.substr(cp + 8, end == std::string::npos ? raw.size() - cp - 8 : end - cp - 8);
        }
    }
    a.chunk_bytes = chunk_body.size();

    /* Parse commands + interleaved dialogue */
    int cur_scene = a.initial_scene_id;
    if (cur_scene > 0) a.scene_ids.insert(cur_scene);
    std::map<int, bool> onstage; /* slot -> currently visible on stage */
    double cur_time = 0.0;
    int ev_idx = 0;
    int cur_speak_ev = -1;

    auto commit_speech_text = [&](const std::string &txt) {
        std::string clean = trim(unescape_hhi(txt));
        if (clean.empty() || cur_speak_ev < 0 || (size_t)cur_speak_ev >= a.events.size()) return;
        HhiEvent &sp = a.events[(size_t)cur_speak_ev];
        if (!sp.text.empty()) sp.text += " ";
        sp.text += clean;
        int w = count_words(clean);
        if (w > 0) {
            double dur = std::max(0.35, (double)w / 2.6 + 0.25); /* ~156 wpm SoftVoice clock */
            cur_time += dur;
            a.total_words += w;
            if (HhiChar *ch = find_char(a, sp.char_id)) {
                ch->words += w;
                ch->est_sec += dur;
            }
        }
    };

    size_t pos = 0;
    while (pos < chunk_body.size()) {
        size_t open = chunk_body.find("<<", pos);
        if (open == std::string::npos) {
            commit_speech_text(chunk_body.substr(pos));
            break;
        }
        if (open > pos) commit_speech_text(chunk_body.substr(pos, open - pos));
        size_t close = chunk_body.find(">>", open + 2);
        if (close == std::string::npos) break;
        std::string inner = trim(chunk_body.substr(open + 2, close - open - 2));
        pos = close + 2;

        HhiEvent ev;
        ev.index = ++ev_idx;
        ev.scene_id = cur_scene;
        ev.est_time_s = cur_time;

        if (inner.rfind("17 ", 0) == 0 || inner.rfind("17\t", 0) == 0) {
            ev.opcode = 17;
            ev.kind = "Pronunciation";
            std::string rest = trim(inner.substr(2));
            size_t z = rest.find("\\0");
            std::string surf = unescape_hhi(trim(z == std::string::npos ? rest : rest.substr(0, z)));
            std::string repl = unescape_hhi(trim(z == std::string::npos ? "" : rest.substr(z + 2)));
            a.pron_overrides.push_back({surf, repl});
            ev.summary = "'" + surf + "' -> '" + repl + "'";
            a.events.push_back(ev);
            continue;
        }
        if (inner.rfind("8 ", 0) == 0 || inner.rfind("8\t", 0) == 0) {
            ev.opcode = 8;
            ev.kind = "Opening Shot";
            std::string rest = trim(inner.substr(1));
            std::istringstream iss(rest);
            int sid = 0, style = 0;
            iss >> sid >> style;
            std::string rem;
            std::getline(iss, rem);
            rem = trim(rem);
            size_t z = rem.find("\\0");
            std::string ttl = unescape_hhi(trim(z == std::string::npos ? rem : rem.substr(0, z)));
            std::string tail = (z == std::string::npos) ? "" : rem.substr(z + 2);
            auto tn = parse_ints(tail);
            cur_scene = sid;
            a.scene_ids.insert(sid);
            a.total_scenes++;
            a.shot_count++;
            a.title_count++;
            if (a.title.empty() && !ttl.empty()) a.title = ttl;
            onstage.clear();
            int nact = tn.empty() ? 0 : std::max(0, tn[0]);
            for (int i = 0; i < nact && 1 + i * 3 + 2 < (int)tn.size(); i++) {
                int sl = tn[1 + i * 3], x = tn[1 + i * 3 + 1];
                onstage[sl] = (x >= -20 && x <= 520);
            }
            cur_time += 2.5;
            ev.scene_id = cur_scene;
            ev.text = ttl;
            ev.summary = "Scene #" + std::to_string(sid) + " | \"" + ttl + "\" (" + std::to_string(nact) + " actors)";
            a.events.push_back(ev);
            continue;
        }
        if (inner.rfind("9 ", 0) == 0 || inner.rfind("9\t", 0) == 0) {
            ev.opcode = 9;
            ev.kind = "Title Card";
            std::string rest = trim(inner.substr(1));
            size_t sp = rest.find_first_of(" \t");
            int style = std::atoi(rest.substr(0, sp).c_str());
            std::string rem = sp == std::string::npos ? "" : trim(rest.substr(sp + 1));
            size_t z = rem.find("\\0");
            std::string ttl = unescape_hhi(trim(z == std::string::npos ? rem : rem.substr(0, z)));
            a.title_count++;
            if (a.title.empty() && !ttl.empty()) a.title = ttl;
            cur_time += 2.2;
            ev.text = ttl;
            ev.summary = "Style " + std::to_string(style) + ": \"" + ttl + "\"";
            a.events.push_back(ev);
            continue;
        }

        auto nums = parse_ints(inner);
        if (nums.empty()) continue;
        int op = nums[0];
        ev.opcode = op;
        auto ga = [&](size_t i) { return (i + 1) < nums.size() ? nums[i + 1] : 0; };
        switch (op) {
            case 18: {
                int sid = ga(0), cnt = ga(1);
                cur_scene = sid;
                a.scene_ids.insert(sid);
                a.total_scenes++;
                a.shot_count++;
                onstage.clear();
                std::ostringstream os;
                os << "Scene #" << sid << " (" << cnt << " staged";
                for (int i = 0; i < cnt && 2 + i * 6 + 5 < (int)nums.size(); i++) {
                    int sl = nums[3 + i * 6], x = nums[4 + i * 6], y = nums[5 + i * 6];
                    onstage[sl] = (x >= -20 && x <= 520);
                    if (i < 3) os << ", " << char_name_of(a, sl) << "@(" << x << "," << y << ")";
                }
                os << ")";
                cur_time += 1.0;
                ev.scene_id = cur_scene;
                ev.kind = "Scene / Shot";
                ev.summary = os.str();
                break;
            }
            case 5: {
                int snd = ga(0);
                a.sound_counts[snd]++;
                ev.kind = "Sound / Music";
                ev.summary = "Play snd #" + std::to_string(snd);
                break;
            }
            case 7: {
                int sl = ga(0);
                ev.char_id = sl;
                ev.kind = "Speak";
                ev.summary = char_name_of(a, sl);
                a.total_lines++;
                if (HhiChar *ch = find_char(a, sl)) {
                    ch->lines++;
                    if (sl == 0 || onstage[sl]) ch->onstage_lines++;
                    else ch->offstage_lines++;
                }
                cur_speak_ev = (int)a.events.size();
                break;
            }
            case 1: {
                int sl = ga(0), pose = ga(1);
                ev.char_id = sl;
                ev.kind = "Pose";
                ev.summary = char_name_of(a, sl) + " -> pose " + std::to_string(pose);
                if (HhiChar *ch = find_char(a, sl)) ch->poses_actions++;
                break;
            }
            case 2: {
                int sl = ga(0), m = ga(1);
                ev.char_id = sl;
                ev.kind = "Mood";
                ev.summary = char_name_of(a, sl) + " -> " + mood_name(m) + " (" + std::to_string(m) + ")";
                if (HhiChar *ch = find_char(a, sl)) ch->moods[m]++;
                break;
            }
            case 3: {
                int sl = ga(0), x = ga(1), y = ga(2);
                ev.char_id = sl;
                onstage[sl] = (x >= -20 && x <= 520);
                ev.kind = "Move";
                ev.summary = char_name_of(a, sl) + " moves to (" + std::to_string(x) + ", " + std::to_string(y) + ")";
                if (HhiChar *ch = find_char(a, sl)) ch->poses_actions++;
                cur_time += 0.6;
                break;
            }
            case 4: {
                int sl = ga(0), dir = ga(1);
                static const char *dirs[] = {"front", "left", "right", "back"};
                ev.char_id = sl;
                ev.kind = "Facing";
                ev.summary = char_name_of(a, sl) + " faces " + dirs[(dir >= 0 && dir < 4) ? dir : 0];
                break;
            }
            case 12: {
                int sl = ga(0), st = ga(1);
                ev.char_id = sl;
                ev.kind = "Talk State";
                ev.summary = char_name_of(a, sl) + (st == 1 ? " starts talking" : " stops talking");
                break;
            }
            case 13: {
                int n = ga(0);
                a.beat_count++;
                cur_time += std::max(0.5, (double)n * 0.8);
                ev.kind = "Beat / Pause";
                ev.summary = "Pause (" + std::to_string(n) + ")";
                break;
            }
            case 14: {
                ev.kind = "Action Flag";
                ev.summary = "Action-band flag (" + std::to_string(ga(0)) + ", " + std::to_string(ga(1)) + ")";
                break;
            }
            case 15: {
                int sl = ga(0), x = ga(1), y = ga(2), p = ga(3);
                ev.char_id = sl;
                ev.kind = "Walk Start";
                ev.summary = char_name_of(a, sl) + " walk from (" + std::to_string(x) + "," + std::to_string(y) + ") pose " + std::to_string(p);
                if (HhiChar *ch = find_char(a, sl)) ch->poses_actions++;
                break;
            }
            case 16: {
                int sl = ga(0), st = ga(1);
                ev.char_id = sl;
                onstage[sl] = (st != 0);
                ev.kind = "Visibility";
                ev.summary = char_name_of(a, sl) + (st ? " becomes visible" : " becomes invisible");
                break;
            }
            case 19: {
                int sl = ga(0), st = ga(1);
                ev.char_id = sl;
                ev.kind = "Actor State";
                ev.summary = char_name_of(a, sl) + " state=" + std::to_string(st);
                if (HhiChar *ch = find_char(a, sl)) ch->poses_actions++;
                break;
            }
            default: {
                ev.kind = "Unknown";
                ev.summary = "Unknown opcode " + std::to_string(op);
                a.warnings.push_back("Unknown opcode <<" + std::to_string(op) + ">> at event #" + std::to_string(ev.index));
                break;
            }
        }
        if (ev.opcode == 8 || ev.opcode == 18) cur_speak_ev = -1;
        a.events.push_back(ev);
    }
    a.est_duration_sec = cur_time;
    if ((int)a.cast.size() != a.num_chars_hdr) {
        a.warnings.push_back("Header numChars (" + std::to_string(a.num_chars_hdr) +
                             ") differs from resolved cast count (" + std::to_string(a.cast.size()) + ")");
    }
    if (a.version == 100) {
        a.warnings.push_back("Original Hollywood (1995) v100 format — uses 11-slot cast & opcodes 8/12/14");
    }
    return true;
}

static std::string json_escape(const std::string &s) {
    std::string o;
    o.reserve(s.size() + 8);
    for (unsigned char c : s) {
        if (c == '"') o += "\\\"";
        else if (c == '\\') o += "\\\\";
        else if (c == '\n') o += "\\n";
        else if (c == '\r') o += "\\r";
        else if (c == '\t') o += "\\t";
        else if (c < 0x20) { char b[8]; snprintf(b, sizeof b, "\\u%04x", c); o += b; }
        else o.push_back((char)c);
    }
    return o;
}

static std::string fmt_duration(double sec) {
    int s = (int)std::round(sec);
    char buf[32];
    snprintf(buf, sizeof buf, "%d:%02d", s / 60, s % 60);
    return buf;
}

static std::string top_mood_str(const HhiChar &c) {
    if (c.moods.empty()) return "Neutral";
    int best_m = 0, best_n = -1;
    for (const auto &kv : c.moods) if (kv.second > best_n) { best_n = kv.second; best_m = kv.first; }
    return std::string(mood_name(best_m)) + " (" + std::to_string(best_n) + ")";
}

static std::string export_json(const HhiAnalysis &a) {
    std::ostringstream o;
    o << "{\n";
    o << "  \"path\": \"" << json_escape(a.path) << "\",\n";
    o << "  \"title\": \"" << json_escape(a.title) << "\",\n";
    o << "  \"version\": " << a.version << ",\n";
    o << "  \"file_bytes\": " << a.file_bytes << ",\n";
    o << "  \"chunk_bytes\": " << a.chunk_bytes << ",\n";
    o << "  \"initial_scene_id\": " << a.initial_scene_id << ",\n";
    o << "  \"total_scenes\": " << a.total_scenes << ",\n";
    o << "  \"shot_count\": " << a.shot_count << ",\n";
    o << "  \"title_count\": " << a.title_count << ",\n";
    o << "  \"beat_count\": " << a.beat_count << ",\n";
    o << "  \"cast_size\": " << a.cast.size() << ",\n";
    o << "  \"total_lines\": " << a.total_lines << ",\n";
    o << "  \"total_words\": " << a.total_words << ",\n";
    o << "  \"est_duration_sec\": " << a.est_duration_sec << ",\n";
    o << "  \"cast\": [\n";
    for (size_t i = 0; i < a.cast.size(); i++) {
        const auto &c = a.cast[i];
        double pct = a.total_words > 0 ? 100.0 * c.words / a.total_words : 0.0;
        o << "    {\"slot\":" << c.slot << ",\"name\":\"" << json_escape(c.name) << "\","
          << "\"gender\":\"" << (c.gender == 1 ? "Male" : "Female") << "\","
          << "\"body_id\":" << c.body_id << ",\"voice_id\":" << c.voice_id << ","
          << "\"role\":\"" << role_name(c.role_id) << "\",\"lines\":" << c.lines << ","
          << "\"words\":" << c.words << ",\"pct_dialogue\":" << pct << ","
          << "\"est_sec\":" << c.est_sec << ",\"poses_actions\":" << c.poses_actions << ","
          << "\"onstage_lines\":" << c.onstage_lines << ",\"offstage_lines\":" << c.offstage_lines << "}"
          << (i + 1 < a.cast.size() ? "," : "") << "\n";
    }
    o << "  ],\n  \"sounds\": {";
    size_t si = 0;
    for (const auto &kv : a.sound_counts) {
        if (si++) o << ", ";
        o << "\"" << kv.first << "\": " << kv.second;
    }
    o << "},\n  \"pronunciation_overrides\": [\n";
    for (size_t i = 0; i < a.pron_overrides.size(); i++) {
        o << "    {\"surface\":\"" << json_escape(a.pron_overrides[i].surface)
          << "\",\"replacement\":\"" << json_escape(a.pron_overrides[i].replacement) << "\"}"
          << (i + 1 < a.pron_overrides.size() ? "," : "") << "\n";
    }
    o << "  ],\n  \"map_slots\": [\n";
    for (size_t i = 0; i < a.map_slots.size(); i++) {
        const auto &m = a.map_slots[i];
        o << "    {\"offset\":" << m.offset << ",\"length\":" << m.length
          << ",\"char_id\":" << m.char_id << ",\"type\":" << m.slot_type << "}"
          << (i + 1 < a.map_slots.size() ? "," : "") << "\n";
    }
    o << "  ],\n  \"warnings\": [";
    for (size_t i = 0; i < a.warnings.size(); i++) {
        if (i) o << ", ";
        o << "\"" << json_escape(a.warnings[i]) << "\"";
    }
    o << "]\n}\n";
    return o.str();
}

static std::string export_markdown(const HhiAnalysis &a) {
    std::ostringstream o;
    o << "# " << (a.title.empty() ? a.path : a.title) << "\n\n";
    o << "## Overview & Metadata\n";
    o << "- **File**: `" << a.path << "`\n";
    o << "- **Format Version**: `" << a.version << "` (" << (a.version == 100 ? "Original Hollywood 1995" : "Hollywood High 1996") << ")\n";
    o << "- **Size**: " << a.file_bytes << " bytes total (" << a.chunk_bytes << " bytes script chunk)\n";
    o << "- **Scenes / Shots / Titles / Beats**: " << a.total_scenes << " scenes · " << a.shot_count << " shots · " << a.title_count << " titles · " << a.beat_count << " beats\n";
    o << "- **Cast / Lines / Words / Est. Duration**: " << a.cast.size() << " cast · " << a.total_lines << " lines · " << a.total_words << " words · ~" << fmt_duration(a.est_duration_sec) << "\n\n";
    o << "## Cast & Speaking Breakdown\n\n";
    o << "| Slot | Name | Gender | Body | Voice | Role | Lines | Words | % | Est. Time | Top Mood | Actions | On/Off |\n";
    o << "|---:|---|---|---:|---:|---|---:|---:|---:|---|---|---:|---|\n";
    for (const auto &c : a.cast) {
        double pct = a.total_words > 0 ? 100.0 * c.words / a.total_words : 0.0;
        char pbuf[16]; snprintf(pbuf, sizeof pbuf, "%.1f%%", pct);
        o << "| " << c.slot << " | " << c.name << " | " << (c.gender == 1 ? "M" : "F")
          << " | " << c.body_id << " | " << c.voice_id << " | " << role_name(c.role_id)
          << " | " << c.lines << " | " << c.words << " | " << pbuf << " | " << fmt_duration(c.est_sec)
          << " | " << top_mood_str(c) << " | " << c.poses_actions
          << " | " << c.onstage_lines << "/" << c.offstage_lines << " |\n";
    }
    o << "\n## Screenplay\n\n";
    for (const auto &ev : a.events) {
        if (ev.opcode == 8 || ev.opcode == 18) o << "\n### [" << fmt_duration(ev.est_time_s) << "] " << ev.summary << "\n\n";
        else if (ev.opcode == 9) o << "> **TITLE**: " << ev.text << "\n\n";
        else if (ev.opcode == 5) o << "*(" << ev.summary << ")*\n\n";
        else if (ev.opcode == 7 && !ev.text.empty()) o << "**" << ev.summary << "**: " << ev.text << "\n\n";
    }
    return o.str();
}

static std::string export_txt(const HhiAnalysis &a) {
    std::ostringstream o;
    o << "======================================================================\n";
    o << "  " << (a.title.empty() ? a.path : a.title) << "\n";
    o << "  Version " << a.version << " | " << a.total_scenes << " scenes | "
      << a.total_lines << " lines | " << a.total_words << " words | ~" << fmt_duration(a.est_duration_sec) << "\n";
    o << "======================================================================\n\n";
    for (const auto &ev : a.events) {
        if (ev.opcode == 8 || ev.opcode == 18) o << "\n--- [" << fmt_duration(ev.est_time_s) << "] " << ev.summary << " ---\n";
        else if (ev.opcode == 9) o << "\n[TITLE CARD] " << ev.text << "\n";
        else if (ev.opcode == 5) o << "  (SFX/MX: " << ev.summary << ")\n";
        else if (ev.opcode == 7 && !ev.text.empty()) o << "\n" << ev.summary << ":\n  " << ev.text << "\n";
        else if (ev.opcode == 3 || ev.opcode == 15 || ev.opcode == 16) o << "  [" << ev.summary << "]\n";
    }
    return o.str();
}

static HhiAnalysis g_cur_analysis;

} /* namespace */

/* ── AppKit UI ── */
@interface HWHPlayAnalyzerController : NSObject <NSTableViewDataSource, NSTableViewDelegate>
@property (strong) NSWindow *window;
@property (strong) NSTextView *overviewText;
@property (strong) NSTableView *castTable;
@property (strong) NSTableView *timelineTable;
@property (strong) NSTextView *assetsText;
@property (strong) NSTextView *screenplayText;
@property (strong) NSTextField *headerLabel;
@property (nonatomic) int sortCol;
@property (nonatomic) BOOL sortAsc;
- (void)loadPath:(NSString *)path;
- (void)openAnother:(id)sender;
- (void)exportJSON:(id)sender;
- (void)exportMD:(id)sender;
- (void)exportTXT:(id)sender;
@end

static HWHPlayAnalyzerController *g_pa_ctrl;

@implementation HWHPlayAnalyzerController

- (void)buildUI {
    const CGFloat W = 880, H = 620;
    NSWindow *w = [[NSWindow alloc]
        initWithContentRect:NSMakeRect(0, 0, W, H)
        styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskResizable | NSWindowStyleMaskMiniaturizable
        backing:NSBackingStoreBuffered defer:NO];
    w.title = @"Analyze This Play — Hollywood High";
    w.releasedWhenClosed = NO;
    w.minSize = NSMakeSize(720, 480);
    self.window = w;
    NSView *cv = w.contentView;

    /* Top bar: title + action buttons */
    self.headerLabel = [NSTextField labelWithString:@"No play loaded"];
    self.headerLabel.frame = NSMakeRect(16, H - 38, W - 360, 24);
    self.headerLabel.font = [NSFont boldSystemFontOfSize:14];
    self.headerLabel.autoresizingMask = NSViewWidthSizable | NSViewMinYMargin;
    [cv addSubview:self.headerLabel];

    struct { NSString *t; SEL s; CGFloat x; CGFloat bw; } topBtns[] = {
        { @"Open Play…", @selector(openAnother:), W - 340, 92 },
        { @"JSON",       @selector(exportJSON:),  W - 242, 72 },
        { @"Markdown",   @selector(exportMD:),    W - 164, 82 },
        { @"TXT",        @selector(exportTXT:),   W - 76,  62 },
    };
    for (int i = 0; i < 4; i++) {
        NSButton *b = [[NSButton alloc] initWithFrame:NSMakeRect(topBtns[i].x, H - 40, topBtns[i].bw, 26)];
        b.title = topBtns[i].t;
        b.bezelStyle = NSBezelStyleRounded;
        b.target = self;
        b.action = topBtns[i].s;
        b.autoresizingMask = NSViewMinXMargin | NSViewMinYMargin;
        [cv addSubview:b];
    }

    NSTabView *tabs = [[NSTabView alloc] initWithFrame:NSMakeRect(12, 12, W - 24, H - 60)];
    tabs.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
    [cv addSubview:tabs];

    NSTextView *(^makeTextTab)(NSString *) = ^NSTextView *(NSString *label) {
        NSTabViewItem *ti = [[NSTabViewItem alloc] initWithIdentifier:label];
        ti.label = label;
        NSScrollView *sv = [[NSScrollView alloc] initWithFrame:tabs.contentRect];
        sv.hasVerticalScroller = YES;
        sv.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
        NSTextView *tv = [[NSTextView alloc] initWithFrame:sv.bounds];
        tv.editable = NO;
        tv.selectable = YES;
        tv.autoresizingMask = NSViewWidthSizable;
        tv.font = [NSFont monospacedSystemFontOfSize:12 weight:NSFontWeightRegular];
        sv.documentView = tv;
        ti.view = sv;
        [tabs addTabViewItem:ti];
        return tv;
    };

    /* Tab 1: Overview & Metadata */
    self.overviewText = makeTextTab(@"Overview & Metadata");

    /* Tab 2: Cast & Speaking Breakdown (Sortable NSTableView) */
    {
        NSTabViewItem *ti = [[NSTabViewItem alloc] initWithIdentifier:@"Cast"];
        ti.label = @"Cast & Speaking";
        NSScrollView *sv = [[NSScrollView alloc] initWithFrame:tabs.contentRect];
        sv.hasVerticalScroller = YES;
        sv.hasHorizontalScroller = YES;
        sv.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
        NSTableView *tv = [[NSTableView alloc] initWithFrame:sv.bounds];
        tv.tag = 1;
        tv.usesAlternatingRowBackgroundColors = YES;
        tv.dataSource = self;
        tv.delegate = self;
        struct { NSString *id_; NSString *title; CGFloat w; } cols[] = {
            { @"slot",    @"#",         32 },
            { @"name",    @"Character", 110 },
            { @"gender",  @"Gen",       40 },
            { @"body",    @"Body",      44 },
            { @"voice",   @"Voice",     46 },
            { @"role",    @"Role",      82 },
            { @"lines",   @"Lines",     48 },
            { @"words",   @"Words",     54 },
            { @"pct",     @"%",         50 },
            { @"time",    @"Est. Time", 68 },
            { @"mood",    @"Top Mood",  96 },
            { @"actions", @"Acts",      46 },
            { @"stage",   @"On/Off",    58 },
        };
        for (int i = 0; i < 13; i++) {
            NSTableColumn *c = [[NSTableColumn alloc] initWithIdentifier:cols[i].id_];
            c.title = cols[i].title;
            c.width = cols[i].w;
            c.sortDescriptorPrototype = [NSSortDescriptor sortDescriptorWithKey:cols[i].id_ ascending:YES];
            [tv addTableColumn:c];
        }
        sv.documentView = tv;
        ti.view = sv;
        [tabs addTabViewItem:ti];
        self.castTable = tv;
    }

    /* Tab 3: Scene, Shot & Pacing Timeline */
    {
        NSTabViewItem *ti = [[NSTabViewItem alloc] initWithIdentifier:@"Timeline"];
        ti.label = @"Scene & Pacing Timeline";
        NSScrollView *sv = [[NSScrollView alloc] initWithFrame:tabs.contentRect];
        sv.hasVerticalScroller = YES;
        sv.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
        NSTableView *tv = [[NSTableView alloc] initWithFrame:sv.bounds];
        tv.tag = 2;
        tv.usesAlternatingRowBackgroundColors = YES;
        tv.dataSource = self;
        tv.delegate = self;
        struct { NSString *id_; NSString *title; CGFloat w; } cols[] = {
            { @"idx",     @"#",       40 },
            { @"time",    @"Time",    56 },
            { @"scene",   @"Scene",   54 },
            { @"kind",    @"Event",   115 },
            { @"summary", @"Details", 520 },
        };
        for (int i = 0; i < 5; i++) {
            NSTableColumn *c = [[NSTableColumn alloc] initWithIdentifier:cols[i].id_];
            c.title = cols[i].title;
            c.width = cols[i].w;
            [tv addTableColumn:c];
        }
        sv.documentView = tv;
        ti.view = sv;
        [tabs addTabViewItem:ti];
        self.timelineTable = tv;
    }

    /* Tab 4: Assets & Diagnostics */
    self.assetsText = makeTextTab(@"Assets & Diagnostics");

    /* Tab 5: Color-Coded Screenplay View */
    self.screenplayText = makeTextTab(@"Screenplay View");
    self.screenplayText.font = [NSFont systemFontOfSize:13];

    [w center];
}

- (void)refreshViews {
    const HhiAnalysis &a = g_cur_analysis;
    NSString *base = [[NSString stringWithUTF8String:a.path.c_str()] lastPathComponent];
    self.headerLabel.stringValue = [NSString stringWithFormat:@"%@  (v%d · %d scenes · %d lines · ~%s)",
        a.title.empty() ? base : [NSString stringWithUTF8String:a.title.c_str()],
        a.version, a.total_scenes, a.total_lines, fmt_duration(a.est_duration_sec).c_str()];

    /* Tab 1: Overview */
    std::ostringstream ov;
    ov << "PLAY OVERVIEW & METADATA\n";
    ov << "============================================================\n";
    ov << "  File Path            : " << a.path << "\n";
    ov << "  Play Title           : " << (a.title.empty() ? "(Untitled)" : a.title) << "\n";
    ov << "  Format Version       : " << a.version
       << (a.version == 100 ? "  (Original Hollywood, 1995)" : "  (Hollywood High, 1996)") << "\n";
    ov << "  Total File Size      : " << a.file_bytes << " bytes\n";
    ov << "  Script Chunk Size    : " << a.chunk_bytes << " bytes\n";
    ov << "  Active Map Location  : offset " << a.map_offset << " (" << a.map_length << " bytes)\n";
    ov << "  Initial Scene ID     : " << a.initial_scene_id << "\n";
    ov << "  Total Scenes         : " << a.total_scenes << " (" << a.scene_ids.size() << " unique)\n";
    ov << "  Shot Count           : " << a.shot_count << "\n";
    ov << "  Title Cards          : " << a.title_count << "\n";
    ov << "  Beats / Pauses       : " << a.beat_count << "\n";
    ov << "  Cast Size            : " << a.cast.size() << " characters\n";
    ov << "  Total Spoken Lines   : " << a.total_lines << "\n";
    ov << "  Total Word Count     : " << a.total_words << " words\n";
    ov << "  Est. Playback Length : " << fmt_duration(a.est_duration_sec) << " (SoftVoice clock)\n";
    if (a.total_scenes > 0) {
        ov << "  Avg Pacing Density   : " << (a.total_words / std::max(1, a.total_scenes))
           << " words/scene, " << (a.events.size() / (size_t)std::max(1, a.total_scenes)) << " cues/scene\n";
    }
    self.overviewText.string = [NSString stringWithUTF8String:ov.str().c_str()];

    /* Tab 2 & 3: Reload tables */
    [self.castTable reloadData];
    [self.timelineTable reloadData];

    /* Tab 4: Assets & Diagnostics */
    std::ostringstream ad;
    ad << "SOUND & MUSIC ASSETS (snd )\n";
    ad << "------------------------------------------------------------\n";
    if (a.sound_counts.empty()) ad << "  (none)\n";
    for (const auto &kv : a.sound_counts)
        ad << "  snd #" << kv.first << "   — used " << kv.second << "x\n";

    ad << "\nSCENES & ACTOR BODY RESOURCES\n";
    ad << "------------------------------------------------------------\n";
    ad << "  Scene IDs : ";
    for (int sid : a.scene_ids) ad << "#" << sid << " ";
    ad << "\n  Actor IDs : ";
    for (int bid : a.body_ids) ad << "#" << bid << " ";
    ad << "\n";

    ad << "\nPRONUNCIATION OVERRIDES (<<17>>)\n";
    ad << "------------------------------------------------------------\n";
    if (a.pron_overrides.empty()) ad << "  (none)\n";
    for (const auto &pr : a.pron_overrides)
        ad << "  \"" << pr.surface << "\"  ->  \"" << pr.replacement << "\"\n";

    ad << "\nMAP: BYTE-OFFSET SLOT INDEX (" << a.map_slots.size() << " slots)\n";
    ad << "------------------------------------------------------------\n";
    for (const auto &m : a.map_slots) {
        const char *tp = m.slot_type == 1 ? "Char" : m.slot_type == 2 ? "Chunk" : m.slot_type == 4 ? "Sentinel" : "Other";
        char line[128];
        snprintf(line, sizeof line, "  off=%-6d len=%-6d id=%-3d type=%s\n", m.offset, m.length, m.char_id, tp);
        ad << line;
    }

    ad << "\nDIAGNOSTICS & WARNINGS (" << a.warnings.size() << ")\n";
    ad << "------------------------------------------------------------\n";
    if (a.warnings.empty()) ad << "  No warnings — clean play file.\n";
    for (const auto &ws : a.warnings) ad << "  [!] " << ws << "\n";
    self.assetsText.string = [NSString stringWithUTF8String:ad.str().c_str()];

    /* Tab 5: Color-coded Screenplay */
    NSArray<NSColor *> *palette = @[
        [NSColor secondaryLabelColor], [NSColor systemBlueColor], [NSColor systemPurpleColor],
        [NSColor systemGreenColor], [NSColor systemOrangeColor], [NSColor systemPinkColor],
        [NSColor systemTealColor], [NSColor systemIndigoColor], [NSColor systemBrownColor],
    ];
    NSMutableAttributedString *sp = [NSMutableAttributedString new];
    NSFont *boldF = [NSFont boldSystemFontOfSize:13];
    NSFont *regF  = [NSFont systemFontOfSize:13];
    NSFont *italF = [[NSFontManager sharedFontManager] convertFont:[NSFont systemFontOfSize:12] toHaveTrait:NSFontItalicTrait];
    for (const auto &ev : a.events) {
        if (ev.opcode == 8 || ev.opcode == 18) {
            NSString *s = [NSString stringWithFormat:@"\n[%s] %s\n", fmt_duration(ev.est_time_s).c_str(), ev.summary.c_str()];
            [sp appendAttributedString:[[NSAttributedString alloc] initWithString:s attributes:@{
                NSFontAttributeName: boldF, NSForegroundColorAttributeName: [NSColor systemCyanColor]
            }]];
        } else if (ev.opcode == 9) {
            NSString *s = [NSString stringWithFormat:@"\nTITLE CARD: %s\n", ev.text.c_str()];
            [sp appendAttributedString:[[NSAttributedString alloc] initWithString:s attributes:@{
                NSFontAttributeName: boldF, NSForegroundColorAttributeName: [NSColor systemYellowColor]
            }]];
        } else if (ev.opcode == 5) {
            NSString *s = [NSString stringWithFormat:@"  (%s)\n", ev.summary.c_str()];
            [sp appendAttributedString:[[NSAttributedString alloc] initWithString:s attributes:@{
                NSFontAttributeName: italF, NSForegroundColorAttributeName: [NSColor systemGreenColor]
            }]];
        } else if (ev.opcode == 7 && !ev.text.empty()) {
            NSColor *col = palette[(NSUInteger)(ev.char_id >= 0 ? ev.char_id : 0) % palette.count];
            NSString *who = [NSString stringWithFormat:@"\n%s: ", ev.summary.c_str()];
            [sp appendAttributedString:[[NSAttributedString alloc] initWithString:who attributes:@{
                NSFontAttributeName: boldF, NSForegroundColorAttributeName: col
            }]];
            NSString *body = [NSString stringWithFormat:@"%s\n", ev.text.c_str()];
            [sp appendAttributedString:[[NSAttributedString alloc] initWithString:body attributes:@{
                NSFontAttributeName: regF, NSForegroundColorAttributeName: [NSColor labelColor]
            }]];
        }
    }
    [self.screenplayText.textStorage setAttributedString:sp];
}

- (void)loadPath:(NSString *)path {
    if (!path.length) return;
    if (analyze_hhi_file(path.UTF8String, g_cur_analysis)) {
        [self refreshViews];
    }
}

- (NSInteger)numberOfRowsInTableView:(NSTableView *)tv {
    if (tv.tag == 1) return (NSInteger)g_cur_analysis.cast.size();
    return (NSInteger)g_cur_analysis.events.size();
}

- (id)tableView:(NSTableView *)tv objectValueForTableColumn:(NSTableColumn *)col row:(NSInteger)row {
    NSString *cid = col.identifier;
    if (tv.tag == 1) {
        if (row < 0 || (size_t)row >= g_cur_analysis.cast.size()) return @"";
        const HhiChar &c = g_cur_analysis.cast[(size_t)row];
        if ([cid isEqualToString:@"slot"])    return @(c.slot);
        if ([cid isEqualToString:@"name"])    return [NSString stringWithUTF8String:c.name.c_str()];
        if ([cid isEqualToString:@"gender"])  return c.gender == 1 ? @"M" : @"F";
        if ([cid isEqualToString:@"body"])    return @(c.body_id);
        if ([cid isEqualToString:@"voice"])   return @(c.voice_id);
        if ([cid isEqualToString:@"role"])    return [NSString stringWithUTF8String:role_name(c.role_id)];
        if ([cid isEqualToString:@"lines"])   return @(c.lines);
        if ([cid isEqualToString:@"words"])   return @(c.words);
        if ([cid isEqualToString:@"pct"]) {
            double pct = g_cur_analysis.total_words > 0 ? 100.0 * c.words / g_cur_analysis.total_words : 0.0;
            return [NSString stringWithFormat:@"%.1f%%", pct];
        }
        if ([cid isEqualToString:@"time"])    return [NSString stringWithUTF8String:fmt_duration(c.est_sec).c_str()];
        if ([cid isEqualToString:@"mood"])    return [NSString stringWithUTF8String:top_mood_str(c).c_str()];
        if ([cid isEqualToString:@"actions"]) return @(c.poses_actions);
        if ([cid isEqualToString:@"stage"])   return [NSString stringWithFormat:@"%d / %d", c.onstage_lines, c.offstage_lines];
        return @"";
    }
    if (row < 0 || (size_t)row >= g_cur_analysis.events.size()) return @"";
    const HhiEvent &ev = g_cur_analysis.events[(size_t)row];
    if ([cid isEqualToString:@"idx"])   return @(ev.index);
    if ([cid isEqualToString:@"time"])  return [NSString stringWithUTF8String:fmt_duration(ev.est_time_s).c_str()];
    if ([cid isEqualToString:@"scene"]) return [NSString stringWithFormat:@"#%d", ev.scene_id];
    if ([cid isEqualToString:@"kind"])  return [NSString stringWithUTF8String:ev.kind.c_str()];
    if ([cid isEqualToString:@"summary"]) {
        std::string full = ev.summary;
        if (!ev.text.empty() && ev.opcode == 7) full += ": \"" + ev.text.substr(0, 96) + (ev.text.size() > 96 ? "…" : "\"");
        return [NSString stringWithUTF8String:full.c_str()];
    }
    return @"";
}

- (void)tableView:(NSTableView *)tv sortDescriptorsDidChange:(NSArray<NSSortDescriptor *> *)oldDescriptors {
    (void)oldDescriptors;
    if (tv.tag != 1 || tv.sortDescriptors.count == 0) return;
    NSSortDescriptor *sd = tv.sortDescriptors.firstObject;
    NSString *key = sd.key;
    BOOL asc = sd.ascending;
    std::sort(g_cur_analysis.cast.begin(), g_cur_analysis.cast.end(), [&](const HhiChar &a, const HhiChar &b) {
        int cmp = 0;
        if ([key isEqualToString:@"slot"])         cmp = a.slot - b.slot;
        else if ([key isEqualToString:@"name"])    cmp = a.name.compare(b.name);
        else if ([key isEqualToString:@"gender"])  cmp = a.gender - b.gender;
        else if ([key isEqualToString:@"body"])    cmp = a.body_id - b.body_id;
        else if ([key isEqualToString:@"voice"])   cmp = a.voice_id - b.voice_id;
        else if ([key isEqualToString:@"role"])    cmp = a.role_id - b.role_id;
        else if ([key isEqualToString:@"lines"])   cmp = a.lines - b.lines;
        else if ([key isEqualToString:@"words"] || [key isEqualToString:@"pct"]) cmp = a.words - b.words;
        else if ([key isEqualToString:@"time"])    cmp = (a.est_sec < b.est_sec) ? -1 : (a.est_sec > b.est_sec ? 1 : 0);
        else if ([key isEqualToString:@"actions"]) cmp = a.poses_actions - b.poses_actions;
        else if ([key isEqualToString:@"stage"])   cmp = a.onstage_lines - b.onstage_lines;
        return asc ? (cmp < 0) : (cmp > 0);
    });
    [tv reloadData];
}

- (void)openAnother:(id)sender {
    (void)sender;
    NSOpenPanel *op = [NSOpenPanel openPanel];
    op.title = @"Choose a Hollywood / Hollywood High Play (.hhi)";
    op.allowedContentTypes = @[[UTType typeWithFilenameExtension:@"hhi"]];
    if ([op runModal] == NSModalResponseOK && op.URL.path) {
        [self loadPath:op.URL.path];
    }
}

- (void)saveFormat:(const char *)ext content:(const std::string &)data {
    NSSavePanel *sp = [NSSavePanel savePanel];
    NSString *base = [[[NSString stringWithUTF8String:g_cur_analysis.path.c_str()] lastPathComponent] stringByDeletingPathExtension];
    sp.nameFieldStringValue = [NSString stringWithFormat:@"%@-analysis.%s", base.length ? base : @"play", ext];
    if ([sp runModal] == NSModalResponseOK && sp.URL.path) {
        std::ofstream ofs(sp.URL.path.UTF8String, std::ios::binary);
        ofs.write(data.data(), (std::streamsize)data.size());
    }
}

- (void)exportJSON:(id)sender { (void)sender; [self saveFormat:"json" content:export_json(g_cur_analysis)]; }
- (void)exportMD:(id)sender   { (void)sender; [self saveFormat:"md"   content:export_markdown(g_cur_analysis)]; }
- (void)exportTXT:(id)sender  { (void)sender; [self saveFormat:"txt"  content:export_txt(g_cur_analysis)]; }

@end

extern "C" {

void hwh_app_show_play_analyzer(const char *hhi_path) {
    @autoreleasepool {
        if (!g_pa_ctrl) {
            g_pa_ctrl = [HWHPlayAnalyzerController new];
            [g_pa_ctrl buildUI];
        }
        const char *p = (hhi_path && *hhi_path) ? hhi_path : hwh_current_play_path();
        if (!p || !*p) {
            static const char *fallbacks[] = { "bioclass.hhi", "demo.hhi", "work/hostbuild/game/BIOCLASS.HHI", NULL };
            for (int i = 0; fallbacks[i]; i++) {
                if ([[NSFileManager defaultManager] fileExistsAtPath:[NSString stringWithUTF8String:fallbacks[i]]]) {
                    p = fallbacks[i]; break;
                }
            }
        }
        if (p && *p) [g_pa_ctrl loadPath:[NSString stringWithUTF8String:p]];
        [g_pa_ctrl.window makeKeyAndOrderFront:nil];
        if (!getenv("RECOMP_BACKGROUND")) [NSApp activateIgnoringOtherApps:YES];
    }
}

int hwh_play_analyze_export(const char *hhi_path, const char *out_path, const char *fmt) {
    if (!hhi_path || !out_path || !fmt) return -1;
    HhiAnalysis a;
    if (!analyze_hhi_file(hhi_path, a)) return -2;
    std::string out;
    if (!strcmp(fmt, "json")) out = export_json(a);
    else if (!strcmp(fmt, "md") || !strcmp(fmt, "markdown")) out = export_markdown(a);
    else out = export_txt(a);
    std::ofstream ofs(out_path, std::ios::binary);
    if (!ofs) return -3;
    ofs.write(out.data(), (std::streamsize)out.size());
    return ofs.good() ? 0 : -4;
}

} /* extern "C" */
