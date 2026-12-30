@verb math_utils:halton this none this rxd
@program math_utils:halton
{c} = args;
x = $math_utils:halton1d(7.0, c);
y = $math_utils:halton1d(3.0, c);
o = {};
i = 1;
while (length(o) < c)
  o = {@o, {x[i] * 2, y[i]}};
  i = i + 1;
endwhile
return o;
.
