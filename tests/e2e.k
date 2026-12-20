import std;
import font_bidi from "..";

fn main() {
    let rtl = font_bidi::reorder_runs("ABC", 1);
    assert(rtl.ok && rtl.reversed && rtl.visual[..] == "CBA");

    let bad = font_bidi::reorder_runs("ABC", -1);
    assert(!bad.ok && bad.rc == 1);
    assert(font_bidi::bidi_diagnostic(bad.rc) == "invalid_bidi_level_or_length");

    let ltr = font_bidi::reorder_runs("ABC", 2);
    assert(ltr.ok && !ltr.reversed && ltr.visual[..] == "ABC");
    print("E2E OK");
}
