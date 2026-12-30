@verb prog_options:check_prop_flags this none this rxd
@program prog_options:check_prop_flags
if (typeof(args[1]) != STR)
  return "String value expected.";
endif
return {args[1]};
.
