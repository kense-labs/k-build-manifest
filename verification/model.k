import std;
import build_manifest from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var m = build_manifest::Manifest { .. }; let text = str("import a", i / 8, " from \"./x\";\nimport a", i % 8, " from \"./y\";");
        let ok = build_manifest::parse_manifest(text, m); law(i, i / 8 != i % 8, ok, if ok { m.n == 2 && m.sources[1][..] == "./y" } else { m.n == 0 }); }
}
