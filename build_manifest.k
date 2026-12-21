namespace build_manifest;

import std;

struct Manifest { names: u8[..63][64] = [default<u8[..63]>(); 64], sources: u8[..255][64] = [default<u8[..255]>(); 64], n: i64 = 0 }
inline fn parse_manifest(s: const u8[:], out: Manifest&) -> bool {
    var tmp = Manifest { .. };
    for line in split(s, '\n') { let row = trim(line); if !starts_with(row, "import ") { continue; }
        let name, rest, has = split_once(row[7..], " from "); if !has { continue; }
        if name.len == 0 || name.len > 63 || tmp.n == 64 || ascii::is_digit(name[0]) { return false; }
        for c in name { if !ascii::is_alnum(c) && c != '_' { return false; } }
        if !starts_with(rest, "\"") { return false; }
        let source, suffix, found = split_once(rest[1..], "\";");
        if !found || source.len == 0 || source.len > 255 || (trim(suffix).len != 0 && !starts_with(trim(suffix), "//")) { return false; }
        if !starts_with(source, ".") && !starts_with(source, "/") {
            let repo, ref, ok = split_once(source, 64); if !ok || ref.len == 0 || !contains(repo, 47) { return false; } }
        for j in tmp.n { if tmp.names[j][..] == name { return false; } }
        tmp.names[tmp.n] = name; tmp.sources[tmp.n] = source; tmp.n += 1; }
    out = tmp; return true;
}
