namespace linalg_strides;

import std;
import .internal.linalg_strides_core;

struct StrideView {
    ok:         bool = false,
    rc:         i64  = 0,
    offset:     i64  = 0,
    rows:       i64  = 0,
    cols:       i64  = 0,
    stride_r:   i64  = 0,
    stride_c:   i64  = 0,
    contiguous: bool = false,
    max_index:  i64  = 0,
}

inline fn strides_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid view shape or stride"; }
    return "view exceeds backing buffer";
}

inline fn view_stride(buf_len: i64, offset: i64, rows: i64, cols: i64, sr: i64, sc: i64) -> StrideView {
    if buf_len < 1 || offset < 0 || rows < 1 || cols < 1 || sr < 1 || sc < 1 {
        return StrideView { ok: false, rc: 1, .. };
    }
    let max_idx = linalg_strides_core::max_touched_index(offset, rows, cols, sr, sc);
    if max_idx >= buf_len {
        return StrideView { ok: false, rc: 2, .. };
    }
    return StrideView {
        ok:         true,
        rc:         0,
        offset:     offset,
        rows:       rows,
        cols:       cols,
        stride_r:   sr,
        stride_c:   sc,
        contiguous: linalg_strides_core::is_row_major_contiguous(cols, sr, sc),
        max_index:  max_idx,
    };
}

inline fn at_index(v: StrideView&, r: i64, c: i64) -> i64 {
    return v.offset + r * v.stride_r + c * v.stride_c;
}
