@verb build_options:check_create_flags this none this rxd
@program build_options:check_create_flags
if (typeof(args[1]) != STR)
  return "String value expected.";
endif
return {args[1]};
.
