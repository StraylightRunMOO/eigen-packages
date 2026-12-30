@verb math_utils:geometric this none this rxd
@program math_utils:geometric
// geometric(INT|FLOAT x [,INT n]) -- calculates the value of the geometric series at x to the nth term. i.e., approximates 1/(1-x) when |x| < 1. This, of course, is impossible in MOO, but someone may find it useful in some way.
// n defaults to 5. n must be >= 0.
{n, ?order = 5} = args;
if (!(typeof(n) in {INT, FLOAT}) || typeof(order) != INT)
  return E_TYPE;
elseif (order <= 0)
  return E_INVARG;
endif
x = 1;
for i in [1..order]
  x = x + n ^ i;
endfor
return x;
.
