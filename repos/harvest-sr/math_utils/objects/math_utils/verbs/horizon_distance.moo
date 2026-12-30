@verb math_utils:horizon_distance this none this rxd
@program math_utils:horizon_distance
// given an altitude in feet, approximates the
// horizon distance in nautical miles (nm)
{alt} = args;
if (typeof(alt) != FLOAT)
  alt = tofloat(alt);
endif
return 1.17 * sqrt(alt);
.
