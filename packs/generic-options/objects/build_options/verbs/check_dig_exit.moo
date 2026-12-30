@verb build_options:check_dig_exit this none this rxd
@program build_options:check_dig_exit
if (typeof(args[1]) != STR)
  return "String value expected.";
endif
return {args[1]};
.
