@verb math_utils:sqrt this none this rxd
@program math_utils:sqrt
// sqrt(INT|FLOAT n) => largest integer <= square root of n. Returns the same type as the input. (Backwards compatibility)
n = args[1];
return typeof(n) == INT ? toint(sqrt(tofloat(n))) | sqrt(n);
// Old code. Newton's method
if (n < 0)
  return E_RANGE;
elseif (n)
  x1 = n;
  while (x1 > (x2 = (x1 + n / x1) / 2))
    x1 = x2;
  endwhile
  return x1;
else
  return 0;
endif
.
