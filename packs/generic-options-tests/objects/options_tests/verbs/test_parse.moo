@verb options_tests:test_parse this none none rxd
@program options_tests:test_parse
pkg = $edit_options;
r = pkg:parse({"+local"});
if (r != {"local", 1})
  return "+local => " + toliteral(r);
endif
r = pkg:parse({"-local"});
if (r != {"local", 0})
  return "-local => " + toliteral(r);
endif
r = pkg:parse({"!local"});
if (r != {"local", 0})
  return "!local => " + toliteral(r);
endif
r = pkg:parse({"local=1"});
if (r != {"local", 1})
  return "local=1 => " + toliteral(r);
endif
r = pkg:parse({"loc"});
if (r != {"local"})
  return "prefix loc => " + toliteral(r);
endif
r = pkg:parse({"+no-such"});
if (typeof(r) != STR)
  return "unknown should be STR: " + toliteral(r);
endif
return 1;
.
