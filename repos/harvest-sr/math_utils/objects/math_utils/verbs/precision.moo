@verb math_utils:precision this none this rxd
@program math_utils:precision
{digits, pre} = args;
mult = 10.0 ^ pre;
return this:rint(digits * mult) / mult;
.
