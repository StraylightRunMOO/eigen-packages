@verb generic_tests:test_help_msg this none none rxd
@program generic_tests:test_help_msg
hm = `$generic_utils.help_msg ! ANY => 0';
if (typeof(hm) != LIST || !hm)
  return "help_msg => " + toliteral(hm);
endif
if (!index(tostr(hm[1]), "$generic_utils"))
  return "help_msg[1] => " + toliteral(hm[1]);
endif
if (!isa($generic_utils, $root_class))
  return "parent";
endif
return 1;
.
