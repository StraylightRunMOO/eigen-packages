@verb math_utils:AND XOR this none this rxd
@program math_utils:AND XOR
// Only useful for integer input.
{x, y} = args;
if (typeof(x) != INT && typeof(y) != INT)
  return E_TYPE;
endif
table = this.(verb);
if (xsgn = x < 0)
  x = x + $minint;
endif
if (ysgn = y < 0)
  y = y + $minint;
endif
power = 1;
z = 0;
while (x || y)
  z = z + power * table[1 + x % 16][1 + y % 16];
  x = x / 16;
  y = y / 16;
  power = power * 16;
endwhile
if (table[1 + xsgn][1 + ysgn])
  return z + $minint;
else
  return z;
endif
.
