namespace font_bidi_core;

fn is_rtl_level(level: i64) -> bool {
    return (level % 2) == 1;
}
