@verb prog_options:check_eval_time this none this rxd
@program prog_options:check_eval_time
if (typeof(args[1]) != INT)
  return "Number value expected.";
endif
return {args[1]};
.
