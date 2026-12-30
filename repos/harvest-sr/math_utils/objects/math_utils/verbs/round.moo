@verb math_utils:round this none this rxd
@program math_utils:round
{n, ?digits = 0} = args;
if (typeof(n) == INT)
  return n;
elseif (typeof(n) != FLOAT)
  n = tofloat(n);
endif
if (digits == 0)
  return round(n);
endif
m = 10.0 ^ digits;
return round(n * m) / m;
.
