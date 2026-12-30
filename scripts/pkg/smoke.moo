"Eigenboot pack smoke: $root_class, $generic_utils, amalgamated utils.";

opts = ["cored" -> 1];
fails = {};
catalog = {
  "hello-utils",
  "generic-utils",
  "string-utils",
  "list-utils",
  "set-utils",
  "math-utils",
  "time-utils",
  "match-utils",
  "object-utils",
  "code-utils",
  "command-utils",
  "perm-utils",
  "seq-utils",
  "lock-utils",
  "gender-utils",
  "building-utils",
  "convert-utils",
  "edit-utils",
  "ansi-utils",
  "matrix-utils",
  "menu-utils",
  "quota-utils",
  "object-quota-utils",
  "wiz-utils",
  "eigen-pkg"
};

if (`$root_class ! ANY => #-1' != #1)
  fails = {@fails, "root_class"};
endif

for name in (catalog)
  r = snap_apply(name, opts);
  server_log("APPLY " + name + " => " + toliteral(r["ok"]));
  if (!r["ok"])
    fails = {@fails, name};
    server_log(toliteral(r["errors"]));
  endif
endfor

if (fails)
  server_log("SMOKE FAILED apply: " + toliteral(fails));
  return 0;
endif
server_log("PHASE apply done ticks=" + tostr(ticks_left()));

if (!isa($generic_utils, $root_class))
  fails = {@fails, "generic_parent"};
endif
if (!isa($string_utils, $generic_utils) || !isa($list_utils, $generic_utils))
  fails = {@fails, "utils_parent"};
endif
if (!isa($hello, $root_class))
  fails = {@fails, "hello_parent"};
endif
if ($math_utils != $trig_utils)
  fails = {@fails, "trig_alias"};
endif
if ($quota_utils != $byte_quota_utils)
  fails = {@fails, "byte_quota_alias"};
endif
if (typeof($pkg.catalog) != LIST || length($pkg.catalog) < length(catalog))
  fails = {@fails, "pkg_catalog"};
endif

st = `$pkg:status() ! ANY => 0';
if (typeof(st) != MAP || !st["ok"])
  fails = {@fails, "pkg_status"};
endif
rv = `$pkg:review("hello-utils") ! ANY => 0';
if (typeof(rv) != MAP || !rv["ok"])
  fails = {@fails, "pkg_review"};
endif
if (`$pkg:is_url("https://github.com/you/moo-combat") ! ANY => 0' != 1)
  fails = {@fails, "pkg_is_url"};
endif
if (`$pkg:name_from_spec("https://github.com/you/moo-combat.git") ! ANY => ""' != "moo-combat")
  fails = {@fails, "pkg_name_from_spec"};
endif
`$pkg:has_git() ! ANY => 0';

g = $hello:greet();
if (g != "hello, world")
  fails = {@fails, "greet"};
endif

bits = $string_utils:explode("a b c");
if (bits != {"a", "b", "c"})
  fails = {@fails, "explode"};
endif

joined = $string_utils:from_list({"x", "y"}, "-");
if (joined != "x-y")
  fails = {@fails, "from_list"};
endif

el = $string_utils:english_list({"red", "green", "blue"});
server_log("english_list => " + toliteral(el));
if (el != "red, green, and blue")
  fails = {@fails, "english_list"};
endif

sp = $string_utils:space(3, ".");
if (sp != "...")
  fails = {@fails, "space"};
endif

lf = $string_utils:left("hi", 5);
if (lf != "hi   ")
  fails = {@fails, "left"};
endif

if (!$string_utils:is_numeric("42") || $string_utils:is_numeric("nope"))
  fails = {@fails, "is_numeric"};
endif

if ($string_utils:pluralize("box") != "boxes")
  fails = {@fails, "pluralize"};
endif

if ($string_utils:uppercase("moo") != "MOO")
  fails = {@fails, "uppercase"};
endif

if ($string_utils:trim("  hi  ") != "hi")
  fails = {@fails, "trim"};
endif

mk = $list_utils:make(3, "z");
if (mk != {"z", "z", "z"})
  fails = {@fails, "make"};
endif

rg = $list_utils:range(2, 4);
if (rg != {2, 3, 4})
  fails = {@fails, "range"};
endif

al = {{"a", 1}, {"b", 2}};
if ($list_utils:assoc("b", al) != {"b", 2})
  fails = {@fails, "assoc"};
endif

fl = $list_utils:flatten({{1, 2}, {3}});
if (fl != {1, 2, 3})
  fails = {@fails, "flatten"};
endif

if ($list_utils:setadd({1, 2}, 3) != {1, 2, 3})
  fails = {@fails, "setadd"};
endif

if ($list_utils:difference({1, 2, 3}, {2}) != {1, 3})
  fails = {@fails, "difference"};
endif

if ($set_utils:union({1, 2}, {2, 3}) != {1, 2, 3})
  fails = {@fails, "set_union"};
endif

if ($string_utils:chop("abcdef", 2) != {"ab", "cd", "ef"})
  fails = {@fails, "chop"};
endif
if (!$string_utils:starts_with("hello", "he") || $string_utils:ends_with("hello", "x"))
  fails = {@fails, "starts_with"};
endif
if ($string_utils:roman_numerals(77) != "LXXVII" || $string_utils:roman_numerals("XCII") != 92)
  fails = {@fails, "roman"};
endif
if ($list_utils:first({9, 8, 7}) != 9 || $list_utils:rest({9, 8, 7}) != {8, 7})
  fails = {@fails, "first_rest"};
endif
if ($list_utils:unique({1, 2, 2, 3}) != {1, 2, 3})
  fails = {@fails, "unique"};
endif
if ($list_utils:index_all({1, 9, 1}, 1) != {1, 3})
  fails = {@fails, "index_all"};
endif

if (`$math_utils:factorial(5) ! ANY => 0' != 120)
  fails = {@fails, "math_factorial"};
endif
if (`$math_utils:pow(2, 10) ! ANY => 0' != 1024)
  fails = {@fails, "math_pow"};
endif
if (`$math_utils:sqrt(9) ! ANY => 0' != 3)
  fails = {@fails, "math_sqrt"};
endif
if (`$math_utils:clamp(5, 0, 3) ! ANY => 0' != 3)
  fails = {@fails, "math_clamp"};
endif
if (`$math_utils:AND(12, 10) ! ANY => 0' != 8)
  fails = {@fails, "math_and"};
endif
if (`$math_utils:XOR(12, 10) ! ANY => 0' != 6)
  fails = {@fails, "math_xor"};
endif
if (`$time_utils:to_seconds("01:00:00") ! ANY => 0' != 3600)
  fails = {@fails, "time_to_seconds"};
endif
if (`$convert_utils:C_to_F(0) ! ANY => 0' != 32.0)
  fails = {@fails, "convert_c_to_f"};
endif

server_log("PHASE pkg_test hello-utils ticks=" + tostr(ticks_left()));
tr = `$pkg:test("hello-utils") ! ANY => 0';
if (typeof(tr) != MAP || !tr["ok"])
  fails = {@fails, "pkg_test"};
  server_log("pkg_test => " + toliteral(tr));
endif
if (valid(`$hello_tests ! ANY => #-1'))
  fails = {@fails, "hello_tests_leaked"};
endif
if (!valid(`$test_utils ! ANY => #-1'))
  fails = {@fails, "test_utils_missing"};
endif
if (!valid(`$hello ! ANY => #-1'))
  fails = {@fails, "hello_removed"};
endif
sk = `$pkg:test("generic-utils") ! ANY => 0';
if (typeof(sk) != MAP || !sk["ok"] || `sk["skipped"] ! ANY => 0')
  fails = {@fails, "pkg_test_generic"};
  server_log("pkg_test_generic => " + toliteral(sk));
endif
if (valid(`$generic_tests ! ANY => #-1'))
  fails = {@fails, "generic_tests_leaked"};
endif
ct = `$pkg:test("code-utils") ! ANY => 0';
if (typeof(ct) != MAP || !ct["ok"])
  fails = {@fails, "pkg_test_code"};
  server_log("pkg_test_code => " + toliteral(ct));
endif
if (valid(`$code_tests ! ANY => #-1'))
  fails = {@fails, "code_tests_leaked"};
endif
st = `$pkg:test("set-utils") ! ANY => 0';
if (typeof(st) != MAP || !st["ok"])
  fails = {@fails, "pkg_test_set"};
  server_log("pkg_test_set => " + toliteral(st));
endif
if (valid(`$set_tests ! ANY => #-1'))
  fails = {@fails, "set_tests_leaked"};
endif
server_log("PHASE pkg_test string-utils ticks=" + tostr(ticks_left()));
su = `$pkg:test("string-utils") ! ANY => 0';
if (typeof(su) != MAP || !su["ok"])
  fails = {@fails, "pkg_test_string"};
  server_log("pkg_test_string => " + toliteral(su));
endif
if (valid(`$string_tests ! ANY => #-1'))
  fails = {@fails, "string_tests_leaked"};
endif
lu = `$pkg:test("list-utils") ! ANY => 0';
if (typeof(lu) != MAP || !lu["ok"])
  fails = {@fails, "pkg_test_list"};
  server_log("pkg_test_list => " + toliteral(lu));
endif
if (valid(`$list_tests ! ANY => #-1'))
  fails = {@fails, "list_tests_leaked"};
endif
server_log("PHASE pkg_test math-utils ticks=" + tostr(ticks_left()));
mu = `$pkg:test("math-utils") ! ANY => 0';
if (typeof(mu) != MAP || !mu["ok"])
  fails = {@fails, "pkg_test_math"};
  server_log("pkg_test_math => " + toliteral(mu));
endif
if (valid(`$math_tests ! ANY => #-1'))
  fails = {@fails, "math_tests_leaked"};
endif
tu = `$pkg:test("time-utils") ! ANY => 0';
if (typeof(tu) != MAP || !tu["ok"])
  fails = {@fails, "pkg_test_time"};
  server_log("pkg_test_time => " + toliteral(tu));
endif
if (valid(`$time_tests ! ANY => #-1'))
  fails = {@fails, "time_tests_leaked"};
endif
cu = `$pkg:test("convert-utils") ! ANY => 0';
if (typeof(cu) != MAP || !cu["ok"])
  fails = {@fails, "pkg_test_convert"};
  server_log("pkg_test_convert => " + toliteral(cu));
endif
if (valid(`$convert_tests ! ANY => #-1'))
  fails = {@fails, "convert_tests_leaked"};
endif
qu = `$pkg:test("seq-utils") ! ANY => 0';
if (typeof(qu) != MAP || !qu["ok"])
  fails = {@fails, "pkg_test_seq"};
  server_log("pkg_test_seq => " + toliteral(qu));
endif
if (valid(`$seq_tests ! ANY => #-1'))
  fails = {@fails, "seq_tests_leaked"};
endif
mt = `$pkg:test("match-utils") ! ANY => 0';
if (typeof(mt) != MAP || !mt["ok"])
  fails = {@fails, "pkg_test_match"};
  server_log("pkg_test_match => " + toliteral(mt));
endif
if (valid(`$match_tests ! ANY => #-1'))
  fails = {@fails, "match_tests_leaked"};
endif
ou = `$pkg:test("object-utils") ! ANY => 0';
if (typeof(ou) != MAP || !ou["ok"])
  fails = {@fails, "pkg_test_object"};
  server_log("pkg_test_object => " + toliteral(ou));
endif
if (valid(`$object_tests ! ANY => #-1'))
  fails = {@fails, "object_tests_leaked"};
endif
pu = `$pkg:test("perm-utils") ! ANY => 0';
if (typeof(pu) != MAP || !pu["ok"])
  fails = {@fails, "pkg_test_perm"};
  server_log("pkg_test_perm => " + toliteral(pu));
endif
if (valid(`$perm_tests ! ANY => #-1'))
  fails = {@fails, "perm_tests_leaked"};
endif
lk = `$pkg:test("lock-utils") ! ANY => 0';
if (typeof(lk) != MAP || !lk["ok"])
  fails = {@fails, "pkg_test_lock"};
  server_log("pkg_test_lock => " + toliteral(lk));
endif
if (valid(`$lock_tests ! ANY => #-1'))
  fails = {@fails, "lock_tests_leaked"};
endif
gu = `$pkg:test("gender-utils") ! ANY => 0';
if (typeof(gu) != MAP || !gu["ok"])
  fails = {@fails, "pkg_test_gender"};
  server_log("pkg_test_gender => " + toliteral(gu));
endif
if (valid(`$gender_tests ! ANY => #-1'))
  fails = {@fails, "gender_tests_leaked"};
endif
nu = `$pkg:test("menu-utils") ! ANY => 0';
if (typeof(nu) != MAP || !nu["ok"])
  fails = {@fails, "pkg_test_menu"};
  server_log("pkg_test_menu => " + toliteral(nu));
endif
if (valid(`$menu_tests ! ANY => #-1'))
  fails = {@fails, "menu_tests_leaked"};
endif
xu = `$pkg:test("matrix-utils") ! ANY => 0';
if (typeof(xu) != MAP || !xu["ok"])
  fails = {@fails, "pkg_test_matrix"};
  server_log("pkg_test_matrix => " + toliteral(xu));
endif
if (valid(`$matrix_tests ! ANY => #-1'))
  fails = {@fails, "matrix_tests_leaked"};
endif
cuu = `$pkg:test("command-utils") ! ANY => 0';
if (typeof(cuu) != MAP || !cuu["ok"])
  fails = {@fails, "pkg_test_command"};
  server_log("pkg_test_command => " + toliteral(cuu));
endif
if (valid(`$command_tests ! ANY => #-1'))
  fails = {@fails, "command_tests_leaked"};
endif
eu = `$pkg:test("edit-utils") ! ANY => 0';
if (typeof(eu) != MAP || !eu["ok"])
  fails = {@fails, "pkg_test_edit"};
  server_log("pkg_test_edit => " + toliteral(eu));
endif
if (valid(`$edit_tests ! ANY => #-1'))
  fails = {@fails, "edit_tests_leaked"};
endif
bu = `$pkg:test("building-utils") ! ANY => 0';
if (typeof(bu) != MAP || !bu["ok"])
  fails = {@fails, "pkg_test_building"};
  server_log("pkg_test_building => " + toliteral(bu));
endif
if (valid(`$building_tests ! ANY => #-1'))
  fails = {@fails, "building_tests_leaked"};
endif
au = `$pkg:test("ansi-utils") ! ANY => 0';
if (typeof(au) != MAP || !au["ok"])
  fails = {@fails, "pkg_test_ansi"};
  server_log("pkg_test_ansi => " + toliteral(au));
endif
if (valid(`$ansi_tests ! ANY => #-1'))
  fails = {@fails, "ansi_tests_leaked"};
endif
quu = `$pkg:test("quota-utils") ! ANY => 0';
if (typeof(quu) != MAP || !quu["ok"])
  fails = {@fails, "pkg_test_quota"};
  server_log("pkg_test_quota => " + toliteral(quu));
endif
if (valid(`$quota_tests ! ANY => #-1'))
  fails = {@fails, "quota_tests_leaked"};
endif
oqu = `$pkg:test("object-quota-utils") ! ANY => 0';
if (typeof(oqu) != MAP || !oqu["ok"])
  fails = {@fails, "pkg_test_object_quota"};
  server_log("pkg_test_object_quota => " + toliteral(oqu));
endif
if (valid(`$object_quota_tests ! ANY => #-1'))
  fails = {@fails, "object_quota_tests_leaked"};
endif
wu = `$pkg:test("wiz-utils") ! ANY => 0';
if (typeof(wu) != MAP || !wu["ok"])
  fails = {@fails, "pkg_test_wiz"};
  server_log("pkg_test_wiz => " + toliteral(wu));
endif
if (valid(`$wiz_tests ! ANY => #-1'))
  fails = {@fails, "wiz_tests_leaked"};
endif
ep = `$pkg:test("eigen-pkg") ! ANY => 0';
if (typeof(ep) != MAP || !ep["ok"])
  fails = {@fails, "pkg_test_eigen_pkg"};
  server_log("pkg_test_eigen_pkg => " + toliteral(ep));
endif
if (valid(`$pkg_tests ! ANY => #-1'))
  fails = {@fails, "pkg_tests_leaked"};
endif
tuu = `$pkg:test("test-utils") ! ANY => 0';
if (typeof(tuu) != MAP || !tuu["ok"])
  fails = {@fails, "pkg_test_test_utils"};
  server_log("pkg_test_test_utils => " + toliteral(tuu));
endif
if (valid(`$test_utils_tests ! ANY => #-1'))
  fails = {@fails, "test_utils_tests_leaked"};
endif
server_log("PHASE pkg_test all ticks=" + tostr(ticks_left()));
allr = `$pkg:test("all") ! ANY => 0';
if (typeof(allr) != MAP || !allr["ok"])
  fails = {@fails, "pkg_test_all"};
  server_log("pkg_test_all => " + toliteral(allr));
endif

server_log("PHASE checks done ticks=" + tostr(ticks_left()) + " fails=" + toliteral(fails));
if (fails)
  server_log("EIGENBOOT SMOKE FAILED: " + toliteral(fails));
  return 0;
endif
server_log("EIGENBOOT SMOKE PASSED");
return 1;
