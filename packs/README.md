# MooPack catalog

Stock packs for a fresh EigenMOO. Apply with the Layer 1 builtins (no git required).

`db/eigenboot.db` already has `$root_class` as **#1**. Install `$generic_utils` before the other `*-utils` packs; they are its children.

```
pkg                         list catalog (28 packs)
pkg all                     install every catalog pack
pkg generic-utils
pkg string-utils
pkg list-utils
pkg review hello-utils
pkg test hello-utils
pkg update hello-utils
pkg remove hello-utils
;$pkg:install("https://github.com/you/moo-combat")
;$string_utils:explode("a b c")
;$list_utils:flatten({{1}, {2}})
```

`$pkg:install("all")` (or `pkg all` on eigenboot) applies the whole catalog. `$pkg:install` also takes a git URL when the server is built with `-DEIGENMOO_GIT=ON`: it clones into `repos/cache/<name>`, then `snap_apply`. `$pkg:update` fast-forwards that clone. `$pkg:remove` un-corifies `$` names and never recycles objects that have children outside the pack. `$pkg:publish({$obj}, "name")` is `snap_dump` plus `git_add`/`git_commit` (optional `["push" -> 1]`) into an existing worktree. `$pkg:test("hello-utils")` installs the companion `hello-utils-tests` pack, runs it, then removes it (unless `["keep" -> 1]`). Test packs stay out of the catalog so `pkg all` does not pollute production objects.

### VS Code loop

The live DB is not a git worktree. Snapshot, then git:

1. `$pkg:publish({$warrior_proto}, "moo-combat")` or `snap_dump({$warrior_proto}, "moo-combat")` writes `repos/moo-combat/`.
2. Bind-mount that directory and edit `.moo` files in VS Code.
3. Commit with `$pkg:publish` / `git_commit`, or `git commit` on the host, then `git_checkout` + `snap_apply("moo-combat")` in-MOO.

ToastStunt wizards who never heard of EigenMOO can still paste each `verbs/*.moo` file. Utils packs are children of `$generic_utils`; `pkg` installs that parent first. Dual-cored: `$math_utils` is `$trig_utils`, `$quota_utils` is `$byte_quota_utils`.

Bare names resolve under the configured package catalog if they are not already in the server’s `repos/` sandbox. The catalog defaults to `eigen-packages/packs/` in the server working directory; set `EIGENMOO_PACKAGE_CATALOG` to use another location.

| Pack | `$` name | Parent | Source |
|------|----------|--------|--------|
| `generic-utils` | `$generic_utils` | `$root_class` | ToastCore/LambdaCore empty common parent |
| `string-utils` | `$string_utils` | `$generic_utils` | ToastCore + LambdaCore + GhostCore/enCore extras |
| `generic-options` | `$generic_options`, `$edit_options`, `$prog_options`, `$build_options` | `$generic_utils` | Refactored LambdaCore/SR option lists; `$edit_options` includes `local` |
| `color-utils` | `$color_utils`, `$c`, `$color` | `$generic_utils` | Cleaned SR `$c`: CSS named colors, `<#hex>` / `<name>` parse, chroma wraps |
| `list-utils` | `$list_utils` | `$generic_utils` | ToastCore + LambdaCore + GhostCore/enCore extras |
| `set-utils` | `$set_utils` | `$generic_utils` | ToastCore |
| `math-utils` | `$math_utils`, `$trig_utils` | `$generic_utils` | ToastCore + LambdaCore `pow`/`sqrt`/`AND`/`OR`/`XOR` + SR clamp/stats/rand_*/halton |
| `primitive-protos` | `$generic_proto`, `$int_proto`, `$float_proto`, `$str_proto`, `$list_proto`, `$map_proto`, `$set_proto`, `$err_proto`, `$call_proto`, `$complex_proto`, `$obj_proto` | `$root_class` / `$generic_proto` | SR-style primitive verb dispatch (`"foo":uppercase()`, `{3,1,2}:sort()`) |
| `time-utils` | `$time_utils` | `$generic_utils` | ToastCore |
| `match-utils` | `$match_utils` | `$generic_utils` | ToastCore |
| `object-utils` | `$object_utils` | `$generic_utils` | ToastCore |
| `code-utils` | `$code_utils` | `$generic_utils` | ToastCore |
| `command-utils` | `$command_utils` | `$generic_utils` | ToastCore |
| `perm-utils` | `$perm_utils` | `$generic_utils` | ToastCore |
| `seq-utils` | `$seq_utils` | `$generic_utils` | ToastCore |
| `lock-utils` | `$lock_utils` | `$generic_utils` | ToastCore |
| `gender-utils` | `$gender_utils` | `$generic_utils` | ToastCore |
| `building-utils` | `$building_utils` | `$generic_utils` | ToastCore |
| `convert-utils` | `$convert_utils` | `$generic_utils` | ToastCore |
| `edit-utils` | `$edit_utils` | `$generic_utils` | ToastCore |
| `ansi-utils` | `$ansi_utils` | `$generic_utils` | ToastCore |
| `matrix-utils` | `$matrix_utils` | `$generic_utils` | ToastCore |
| `menu-utils` | `$menu_utils` | `$generic_utils` | ToastCore |
| `quota-utils` | `$quota_utils`, `$byte_quota_utils` | `$generic_utils` | ToastCore verbs |
| `object-quota-utils` | `$object_quota_utils` | `$generic_utils` | ToastCore |
| `wiz-utils` | `$wiz_utils` | `$generic_utils` | ToastCore verbs |
| `hello-utils` | `$hello` | `$root_class` | EigenMOO sanity pack (`"test": "hello-utils-tests"`) |
| `eigen-pkg` | `$pkg` | `$root_class` | picker / installer |
| `test-utils` | `$test_utils` | `$root_class` | harness (`begin`/`ok`/`eq`/`ne`/`fail`/`finish`/`run`); not in catalog |
| `hello-utils-tests` | `$hello_tests` | `$root_class` | ephemeral companion for `$pkg:test("hello-utils")`; not in catalog |
| `code-utils-tests` | `$code_tests` | `$root_class` | `$pkg:test("code-utils")` — `verb_documentation` `//` help; not in catalog |
| `set-utils-tests` | `$set_tests` | `$root_class` | `$pkg:test("set-utils")`; not in catalog |
| `string-utils-tests` | `$string_tests` | `$root_class` | `$pkg:test("string-utils")`; not in catalog |
| `generic-options-tests` | `$options_tests` | `$root_class` | `$pkg:test("generic-options")`; not in catalog |
| `color-utils-tests` | `$color_tests` | `$root_class` | `$pkg:test("color-utils")`; not in catalog |
| `list-utils-tests` | `$list_tests` | `$root_class` | `$pkg:test("list-utils")`; not in catalog |
| `math-utils-tests` | `$math_tests` | `$root_class` | `$pkg:test("math-utils")` (also `$trig_utils`); not in catalog |
| `primitive-protos-tests` | `$proto_tests` | `$root_class` | `$pkg:test("primitive-protos")`; not in catalog |
| `time-utils-tests` | `$time_tests` | `$root_class` | `$pkg:test("time-utils")`; not in catalog |
| `convert-utils-tests` | `$convert_tests` | `$root_class` | `$pkg:test("convert-utils")`; not in catalog |
| `seq-utils-tests` | `$seq_tests` | `$root_class` | `$pkg:test("seq-utils")`; not in catalog |
| `match-utils-tests` | `$match_tests` | `$root_class` | `$pkg:test("match-utils")`; not in catalog |
| `object-utils-tests` | `$object_tests` | `$root_class` | `$pkg:test("object-utils")`; not in catalog |
| `perm-utils-tests` | `$perm_tests` | `$root_class` | `$pkg:test("perm-utils")`; not in catalog |
| `lock-utils-tests` | `$lock_tests` | `$root_class` | `$pkg:test("lock-utils")`; not in catalog |
| `gender-utils-tests` | `$gender_tests` | `$root_class` | `$pkg:test("gender-utils")`; not in catalog |
| `menu-utils-tests` | `$menu_tests` | `$root_class` | `$pkg:test("menu-utils")` (skips live `read`); not in catalog |
| `matrix-utils-tests` | `$matrix_tests` | `$root_class` | `$pkg:test("matrix-utils")`; not in catalog |
| `command-utils-tests` | `$command_tests` | `$root_class` | `$pkg:test("command-utils")` (skips live `read`); not in catalog |
| `edit-utils-tests` | `$edit_tests` | `$root_class` | `$pkg:test("edit-utils")`; not in catalog |
| `building-utils-tests` | `$building_tests` | `$root_class` | `$pkg:test("building-utils")`; not in catalog |
| `ansi-utils-tests` | `$ansi_tests` | `$root_class` | `$pkg:test("ansi-utils")`; not in catalog |
| `quota-utils-tests` | `$quota_tests` | `$root_class` | `$pkg:test("quota-utils")` (also `$byte_quota_utils`); not in catalog |
| `object-quota-utils-tests` | `$object_quota_tests` | `$root_class` | `$pkg:test("object-quota-utils")`; not in catalog |
| `wiz-utils-tests` | `$wiz_tests` | `$root_class` | `$pkg:test("wiz-utils")`; not in catalog |
| `generic-utils-tests` | `$generic_tests` | `$root_class` | `$pkg:test("generic-utils")`; not in catalog |
| `eigen-pkg-tests` | `$pkg_tests` | `$root_class` | `$pkg:test("eigen-pkg")`; not in catalog |
| `test-utils-tests` | `$test_utils_tests` | `$root_class` | `$pkg:test("test-utils")`; not in catalog |

Amalgamation: ToastCore is the baseline. LambdaCore aliases (`join`/`split`, `unique`, `nn`, `connection_hostname_bsd`) and GhostCore/enCore extras (`chop`, `unbreak`, `roman_numerals`, `generate_password`, `first`/`last`/`rest`, `index_all`, `prefix`, …) are merged in. StraylightRun `db/SR.db` supplies `$math_utils` extras (`pow`, `sqrt`, bitwise `AND`/`OR`/`XOR`, `clamp`, `stats`, `halton`, `rand_*` wrappers). Hot paths wrap C builtins: `explode`, `make`/`range`/`assoc`/`iassoc`/`shuffle`/`remove_duplicates`/`reverse`/`random_of`/`all_members`, `uppercase`/`trim*`/`capitalize`/`repeat`/`implode`/`xxhash`/`replace_first`. `$list_utils:difference` is ordered set-difference (a not in b). `is_numeric` accepts ints and floats; `is_integer` is digits-only.

`PACKAGE.json` `depends` is scanned from `$…_utils` (and other catalog `$cored` names) in each pack. `cored_refs` lists other `$player`/`$recycler`/… names the verbs mention; those are not installable packs. `$pkg:install` walks `depends` and breaks cycles.

Each verb file is a paste-compatible `@verb` / `@program` script. Conditionals use MOO's `cond ? a | b`.

### Package tests

Tests live off the production objects. `PACKAGE.json` `"test"` is either a companion pack name or a `$obj:verb` ref. Companion packs set `"run"` (default: first object's `:run`) and depend on `test-utils`. `$test_utils:run(obj)` calls every `test_*` verb (return `1` or a fail string). `$pkg:test(name)` installs the companion, invokes `run`, then `$pkg:remove` with `recycle` unless the companion was already installed or `opts["keep"]`. `$pkg:test("all")` walks the catalog and skips packs with no hook.
