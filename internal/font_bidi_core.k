namespace font_bidi_core;

inline fn is_rtl_level(level: i64) -> bool {
    return (level & 1) == 1;
}
