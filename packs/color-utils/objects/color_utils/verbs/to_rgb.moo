@verb color_utils:to_rgb this none this rxd
@program color_utils:to_rgb
c = this:resolve(args[1]);
if (typeof(c) != INT)
  return c;
endif
return to_rgb(c);
.
