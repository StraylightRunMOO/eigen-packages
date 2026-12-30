@verb prog_options:check_verb_args this none this rxd
@program prog_options:check_verb_args
if (typeof(args[1]) != LIST)
  return "List value expected.";
endif
return {args[1]};
.
