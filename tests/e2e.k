import std;
import sql_migrate from "..";

fn main() {
    var m = sql_migrate::History { .. }; var b: u8[>..] = []; let hash = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef";
    assert(sql_migrate::plan(m, 1, "CREATE TABLE x (v TEXT);", b) && starts_with(b, "BEGIN;"));
    assert(!sql_migrate::apply_migration(m, 1, hash, false) && m.n == 0 && sql_migrate::apply_migration(m, 1, hash, true));
    assert(sql_migrate::apply_migration(m, 1, hash, true) && m.n == 1);
    print("E2E OK");
}
