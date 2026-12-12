import std;
import sql_migrate from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 32 { var m = sql_migrate::History { .. }; let h = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef";
        m.hashes[0] = h; m.n = 1; var next = str(h); if i >= 16 { next[0] = 97; }
        let ok = sql_migrate::apply_migration(m, i % 8, next, i % 16 >= 8);
        law(i, (i % 8 == 1 && i < 16) || (i % 8 == 2 && i % 16 >= 8), ok, m.hashes[0][..] == h && m.n == (if ok && i % 8 == 2 { 2 } else { 1 })); }
}
