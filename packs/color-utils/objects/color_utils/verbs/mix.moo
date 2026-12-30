@verb color_utils:mix invert multiply this none this rxd
@program color_utils:mix
if (verb == "invert")
  c = this:resolve(args[1]);
  return typeof(c) == INT ? color_invert(c) | c;
elseif (verb == "multiply")
  a = this:resolve(args[1]);
  b = this:resolve(args[2]);
  if (typeof(a) != INT)
    return a;
  endif
  if (typeof(b) != INT)
    return b;
  endif
  return color_multiply(a, b);
endif
a = this:resolve(args[1]);
b = this:resolve(args[2]);
if (typeof(a) != INT)
  return a;
endif
if (typeof(b) != INT)
  return b;
endif
return color_mix(a, b);
.
