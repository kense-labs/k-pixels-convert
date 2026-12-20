import std;
import pixels_convert from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rs: i64[2] = [100, 260];
    for ri in 0..2 {
        for sp in 0..4 {
            for g_ok in 0..2 {
                let rv = rs[ri];
                let gv: i64 = if g_ok == 1 { 100 } else { -1 };
                var ci = pixels_convert::ColorInput { r: rv, g: gv, b: 100, target_space: sp };
                let res = pixels_convert::convert_space(ci);
                let exp = (rv <= 255) && (gv >= 0) && (sp <= 2);
                let post = if exp {
                    res.rc == 0 && res.c0 >= 0 && res.c0 <= 255
                } else {
                    res.rc > 0 && res.c0 == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
