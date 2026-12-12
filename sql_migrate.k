namespace sql_migrate;

import std;

struct History { hashes: u8[..64][128] = [default<u8[..64]>(); 128], n: i64 = 0 }
fn apply_migration(m: History&, version: i64, hash: const u8[:], committed: bool) -> bool {
    if version < 1 || version > 128 || hash.len != 64 { return false; }
    for c in hash { if ascii::hex_value(c) < 0 { return false; } }
    if version <= m.n { return m.hashes[version - 1][..] == hash; }
    if version != m.n + 1 || !committed { return false; }
    m.hashes[m.n] = hash; m.n += 1; return true;
}
fn plan(m: History&, version: i64, sql: const u8[:], out: u8[>..]&) -> bool {
    if version != m.n + 1 || version > 128 || trim(sql).len == 0 || contains(sql, 0) { return false; }
    format(out, "BEGIN;\n", sql, "\nCOMMIT;\n"); return true;
}
