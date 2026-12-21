namespace linalg_strides_core;

import std;

inline fn max_touched_index(offset: i64, rows: i64, cols: i64, sr: i64, sc: i64) -> i64 {
    return offset + (rows - 1) * sr + (cols - 1) * sc;
}

inline fn is_row_major_contiguous(cols: i64, sr: i64, sc: i64) -> bool {
    return sc == 1 && sr == cols;
}
