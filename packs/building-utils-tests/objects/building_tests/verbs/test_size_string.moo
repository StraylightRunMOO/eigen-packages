@verb building_tests:test_size_string this none none rxd
@program building_tests:test_size_string
got = `$building_utils:size_string(0) ! ANY => 0';
if (got != " ???")
  return "zero => " + toliteral(got);
endif
got = `$building_utils:size_string(500) ! ANY => 0';
if (got != " <1K")
  return "500 => " + toliteral(got);
endif
got = `$building_utils:size_string("x") ! ANY => 0';
if (got != E_INVARG)
  return "bad type => " + toliteral(got);
endif
return 1;
.
