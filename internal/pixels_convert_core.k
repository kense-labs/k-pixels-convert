namespace pixels_convert_core;

import std;

inline fn rgb_to_gray(r: i64, g: i64, b: i64) -> i64 {
    return (299 * r + 587 * g + 114 * b + 500) / 1000;
}

inline fn rgb_to_cb(r: i64, g: i64, b: i64) -> i64 {
    return 128 + (-169 * r - 331 * g + 500 * b) / 1000;
}

inline fn rgb_to_cr(r: i64, g: i64, b: i64) -> i64 {
    return 128 + (500 * r - 419 * g - 81 * b) / 1000;
}
