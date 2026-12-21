namespace pixels_convert;

import std;
import .internal.pixels_convert_core;

struct ColorInput {
    r:            i64 = 0,
    g:            i64 = 0,
    b:            i64 = 0,
    target_space: i64 = 0,
}

struct ColorOutput {
    ok: bool = false,
    rc: i64  = 0,
    c0: i64  = 0,
    c1: i64  = 0,
    c2: i64  = 0,
}

inline fn convert_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "channel_out_of_range"; }
    if rc == 2 { return "unsupported_color_space"; }
    return "unknown_error";
}

inline fn convert_space(req: ColorInput&) -> ColorOutput {
    if req.r < 0 || req.r > 255 || req.g < 0 || req.g > 255 || req.b < 0 || req.b > 255 {
        return ColorOutput { ok: false, rc: 1, .. };
    }
    if req.target_space == 0 {
        let y = pixels_convert_core::rgb_to_gray(req.r, req.g, req.b);
        return ColorOutput { ok: true, rc: 0, c0: y, c1: y, c2: y };
    }
    if req.target_space == 1 {
        let y = pixels_convert_core::rgb_to_gray(req.r, req.g, req.b);
        let cb = pixels_convert_core::rgb_to_cb(req.r, req.g, req.b);
        let cr = pixels_convert_core::rgb_to_cr(req.r, req.g, req.b);
        return ColorOutput { ok: true, rc: 0, c0: y, c1: cb, c2: cr };
    }
    if req.target_space == 2 {
        let mx = max(req.r, max(req.g, req.b));
        let mn = min(req.r, min(req.g, req.b));
        let d = mx - mn;
        let s = if mx == 0 { 0 } else { (d * 255) / mx };
        return ColorOutput { ok: true, rc: 0, c0: d, c1: s, c2: mx };
    }
    return ColorOutput { ok: false, rc: 2, .. };
}
