@verb options_tests:test_get_set this none none rxd
@program options_tests:test_get_set
pkg = $edit_options;
opts = {};
if (pkg:get(opts, "local"))
  return "empty get local";
endif
opts = pkg:set(opts, "local", 1);
if (typeof(opts) == STR)
  return "set local: " + opts;
endif
if (pkg:get(opts, "local") != 1)
  return "get local after set => " + toliteral(pkg:get(opts, "local"));
endif
if (!("local" in opts))
  return "stored form: " + toliteral(opts);
endif
opts = pkg:set(opts, "local", 0);
if (pkg:get(opts, "local"))
  return "get local after clear";
endif
if ("local" in opts)
  return "false not omitted: " + toliteral(opts);
endif
opts = pkg:set({}, "eval_subs", 1);
if (pkg:get(opts, "eval_subs") != 1)
  return "eval_subs";
endif
return 1;
.
