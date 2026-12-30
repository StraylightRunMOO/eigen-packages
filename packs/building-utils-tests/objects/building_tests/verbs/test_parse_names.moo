@verb building_tests:test_parse_names this none none rxd
@program building_tests:test_parse_names
got = `$building_utils:parse_names("box,crate") ! ANY => 0';
if (got != {"box", {"box", "crate"}})
  return "comma => " + toliteral(got);
endif
got = `$building_utils:parse_names("chest:box,crate") ! ANY => 0';
if (got != {"chest", {"box", "crate"}})
  return "colon => " + toliteral(got);
endif
return 1;
.
