@verb math_utils:bearing_angle this none this rxd
@program math_utils:bearing_angle
{p1, p2} = args;
d = $matrix_utils:vector_sub(p2, p1);
d = d:tofloat();
xy = atan(d[1], d[2]) * 57.2957795130823;
if (xy < 0.0)
  xy = xy + 360.0;
endif
if (d[3] == 0.0)
  return {xy, 0.0};
endif
bearing = {xy, atan(d[3], sqrt(d[1] * d[1] + d[2] * d[2])) * 57.2957795130823};
return bearing;
.
