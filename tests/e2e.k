import std;
import build_manifest from "..";

fn main() {
    var m = build_manifest::Manifest { .. }; var s = str("import std;\nimport a from \"org/repo"); s.push(64); s.append("v1\";\nimport b from \"../b\"; // local");
    assert(build_manifest::parse_manifest(s, m) && m.n == 2 && m.sources[1][..] == "../b");
    assert(!build_manifest::parse_manifest("import x from \"org/unpinned\";", m) && m.n == 2);
    print("E2E OK");
}
