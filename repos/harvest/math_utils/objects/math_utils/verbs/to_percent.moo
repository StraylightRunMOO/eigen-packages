@verb math_utils:to_percent this none this rxd
@program math_utils:to_percent
{per1, per2} = args;
return tofloat(per1) / tofloat(per2) * 100.0;
.
