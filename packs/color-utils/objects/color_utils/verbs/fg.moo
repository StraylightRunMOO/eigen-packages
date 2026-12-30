@verb color_utils:fg this none this rxd
@program color_utils:fg
// $color_utils:fg(spec) => CSI truecolor foreground
c = this:resolve(args[1]);
if (typeof(c) != INT)
  return c;
endif
return fg(c);
.
