@verb options_tests:test_extras this none none rxd
@program options_tests:test_extras
pkg = $edit_options;
opts = pkg:set({}, "parens", 1);
if (typeof(opts) == STR)
  return "set parens: " + opts;
endif
if (pkg:get(opts, "no_parens") != 0)
  return "parens => no_parens 0, got " + toliteral(pkg:get(opts, "no_parens"));
endif
opts = pkg:set({}, "parens", 0);
if (pkg:get(opts, "no_parens") != 1)
  return "+no_parens via -parens => " + toliteral(opts);
endif
opts = pkg:set({}, "noisy_insert", 1);
if (pkg:get(opts, "quiet_insert") != 0)
  return "noisy_insert invert";
endif
return 1;
.
