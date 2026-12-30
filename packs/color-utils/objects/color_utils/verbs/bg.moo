@verb color_utils:bg this none this rxd
@program color_utils:bg
// $color_utils:bg(spec) => CSI truecolor background
c = this:resolve(args[1]);
if (typeof(c) != INT)
  return c;
endif
return bg(c);
.
