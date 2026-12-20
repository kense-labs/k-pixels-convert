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
    assert(pixels_convert::convert_diagnostic(0) == "ok");
    assert(pixels_convert::convert_diagnostic(1) == "channel_out_of_range");
    assert(pixels_convert::convert_diagnostic(2) == "unsupported_color_space");
    assert(pixels_convert::convert_diagnostic(99) == "unknown_error");
    var cov_hsv = pixels_convert::ColorInput { r: 200, g: 100, b: 50, target_space: 2 };
    let cov_rh = pixels_convert::convert_space(cov_hsv);
    assert(cov_rh.ok && cov_rh.c0 == 150 && cov_rh.c2 == 200);
    var cov_bad = pixels_convert::ColorInput { r: 10, g: 10, b: 10, target_space: 9 };
    let cov_e2 = pixels_convert::convert_space(cov_bad);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    print("E2E OK");
}
