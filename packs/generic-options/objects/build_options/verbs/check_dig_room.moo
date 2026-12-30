@verb build_options:check_dig_room this none this rxd
@program build_options:check_dig_room
if (typeof(args[1]) != STR)
  return "String value expected.";
endif
return {args[1]};
.
