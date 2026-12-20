import std;
import pixels_convert from "..";

fn main() {
    var c = pixels_convert::ColorInput { r: 255, g: 255, b: 255, target_space: 0 };
    let r = pixels_convert::convert_space(c);
    assert(r.ok && r.rc == 0 && r.c0 == 255 && r.c1 == 255 && r.c2 == 255);

    var bad = pixels_convert::ColorInput { r: 260, g: 0, b: 0, target_space: 0 };
    let e = pixels_convert::convert_space(bad);
    assert(!e.ok && e.rc == 1);
    assert(pixels_convert::convert_diagnostic(e.rc) == "channel_out_of_range");

    var yuv = pixels_convert::ColorInput { r: 100, g: 100, b: 100, target_space: 1 };
    let r2 = pixels_convert::convert_space(yuv);
    assert(r2.ok && r2.c0 == 100 && r2.c1 == 128 && r2.c2 == 128);
    print("E2E OK");
}
