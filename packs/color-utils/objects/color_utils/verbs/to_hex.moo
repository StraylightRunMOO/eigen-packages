@verb color_utils:to_hex this none this rxd
@program color_utils:to_hex
c = this:resolve(args[1]);
if (typeof(c) != INT)
  return c;
endif
return to_hex(c);
.
