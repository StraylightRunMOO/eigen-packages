@verb options_tests:test_prog_build this none none rxd
@program options_tests:test_prog_build
if (!("list_no_numbers" in $prog_options.names))
  return "prog names: " + toliteral($prog_options.names);
endif
if (!("local" in $edit_options.names))
  return "edit names missing local";
endif
if (!("recycle_warn" in $build_options.names))
  return "build names: " + toliteral($build_options.names);
endif
if (parent($edit_options) != $generic_options)
  return "edit parent";
endif
if (parent($prog_options) != $generic_options)
  return "prog parent";
endif
if (parent($build_options) != $generic_options)
  return "build parent";
endif
opts = $prog_options:set({}, "list_no_numbers", 1);
if ($prog_options:get(opts, "list_no_numbers") != 1)
  return "list_no_numbers";
endif
opts = $build_options:set({}, "create_flags", "f");
if ($build_options:get(opts, "create_flags") != "f")
  return "create_flags => " + toliteral($build_options:get(opts, "create_flags"));
endif
r = $edit_options:show({"local"}, "local");
if (typeof(r) != LIST || !r)
  return "show local => " + toliteral(r);
endif
if (!index(r[1], "local"))
  return "show text => " + r[1];
endif
return 1;
.
