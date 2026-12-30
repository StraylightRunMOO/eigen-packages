@verb color_utils:blend this none this rxd
@program color_utils:blend
// $color_utils:blend(a, b, t) t in 0..1
{a, b, t} = args;
a = this:resolve(a);
b = this:resolve(b);
if (typeof(a) != INT)
  return a;
endif
if (typeof(b) != INT)
  return b;
endif
return blend(a, b, t);
.
