@verb math_utils:rint this none this rxd
@program math_utils:rint
{f} = args;
return trunc(f > 0.0 ? f + 0.5 | f - 0.5);
.
