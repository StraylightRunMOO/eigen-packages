@verb math_utils:minmax this none this rxd
@program math_utils:minmax
{min, n, max} = args;
return max(min, min(max, n));
.
