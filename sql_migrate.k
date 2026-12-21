namespace sql_migrate;

import std;

inline fn is_hex(c: u8) -> bool {
    return (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F');
}
struct History { hashes: u8[..64][128] = [default<u8[..64]>(); 128], n: i64 = 0 }
inline fn apply_migration(m: History&, version: i64, hash: const u8[:], committed: bool) -> bool {
    let idx = version - 1;
    if idx < 0 || idx >= 128 || hash.len != 64 { return false; }
    for c in hash { if !is_hex(c) { return false; } }
    if version <= m.n { return m.hashes[idx][..] == hash; }
    if version != m.n + 1 || !committed { return false; }
    m.hashes[idx] = hash; m.n += 1; return true;
}
inline fn plan(m: History&, version: i64, sql: const u8[:], out: u8[>..]&) -> bool {
    if version != m.n + 1 || version > 128 || trim(sql).len == 0 || contains(sql, 0) { return false; }
    format(out, "BEGIN;\n", sql, "\nCOMMIT;\n"); return true;
}
