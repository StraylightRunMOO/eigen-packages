@verb math_utils:log2 this none this rxd
@program math_utils:log2
{n} = args;
if (typeof(n) != FLOAT)
  n = tofloat(n);
endif
return log(n) / 0.693147180559945;
.
