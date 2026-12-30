@verb math_utils:pow this none this rxd
@program math_utils:pow
// pow(INT|FLOAT x,(INT)|(INT|FLOAT) n) -- returns x raised to the nth power. n must be >= 0. If x is an integer, n must be an integer. If x is a floating point number, n can be either.
{x, n} = args;
if (n < 0)
  return E_INVARG;
elseif (typeof(x) == INT && typeof(n) == FLOAT)
  return E_TYPE;
endif
return x ^ n;
// old code below
n = args[1];
if (power % 2)
  ret = n;
else
  ret = 1;
endif
while (power = power / 2)
  n = n * n;
  if (power % 2)
    ret = ret * n;
  endif
endwhile
return ret;
.
