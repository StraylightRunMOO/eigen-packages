@verb math_utils:halton1d this none this rxd
@program math_utils:halton1d
{b, c} = args;
n = 0.0;
d = 1.0;
o = {};
while (length(o) < c)
  x = d - n;
  if (x == 1)
    n = 1;
    d = d * b;
  else
    y = d / b;
    while (x <= y)
      y = y / b;
    endwhile
    n = (b + 1.0) * y - x;
  endif
  o = {@o, $math_utils:round(n / d * tofloat(c))};
  $cu:sin(0);
endwhile
return o;
.
