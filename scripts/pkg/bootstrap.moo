"Turn a fresh EigenMOO (eigenboot) into a package-picking core.";
"Run: eigenmoo --no-listen -x -f scripts/pkg/bootstrap.moo db/eigenboot.db";

server_log("=== EigenMOO package bootstrap ===");

opts = ["cored" -> 1];

server_log("Hierarchy: $root_class (#1) <- $generic_utils <- $string_utils / $list_utils / …");

r = snap_apply("generic-utils", opts);
server_log("generic-utils " + toliteral(r["ok"]));
r = snap_apply("eigen-pkg", opts);
server_log("eigen-pkg " + toliteral(r["ok"]));

server_log("Then, as wizard:");
server_log("  pkg                     — list packs");
server_log("  pkg all                 — install every catalog pack");
server_log("  pkg string-utils        — install $string_utils");
server_log("  pkg list-utils          — install $list_utils");
server_log("  pkg review hello-utils  — plan only");
server_log("  pkg test hello-utils    — install companion tests, run, remove");
server_log("  pkg update <name>       — ff-pull + snap_apply");
server_log("  pkg remove <name>       — un-corify");
server_log("  ;$pkg:install(\"https://github.com/you/moo-combat\")");
server_log("  ;$string_utils:explode(\"a b\")");
server_log("=== Bootstrap complete ===");
return 1;
