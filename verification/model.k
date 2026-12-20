import std;
import font_bidi from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for lv_i in 0..6 {
        for s_i in 0..4 {
            let lv = if lv_i == 0 { -1 } else if lv_i == 1 { 0 } else if lv_i == 2 { 1 } else if lv_i == 3 { 2 } else if lv_i == 4 { 3 } else { 130 };
            let s: const u8[:] = if s_i == 0 { "" } else if s_i == 1 { "a" } else if s_i == 2 { "ab" } else { "xyz" };
            let exp = lv >= 0 && lv <= 125;
            let r = font_bidi::reorder_runs(s, lv);
            let odd = (lv % 2) == 1;
            let post = if exp {
                let first_ok = if s.len == 0 { true } else if odd { r.visual[0] == s[s.len - 1] } else { r.visual[0] == s[0] };
                r.rc == 0 && r.reversed == odd && r.out_len == s.len && first_ok
            } else {
                r.rc == 1 && r.out_len == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
