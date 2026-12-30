@verb math_utils:turning_radius this none this rxd
@program math_utils:turning_radius
{speed, bank_angle} = args;
if (typeof(speed) != FLOAT)
  speed = tofloat(speed);
endif
if (typeof(bank_angle) != FLOAT)
  bank_angle = tofloat(bank_angle);
endif
angle = tan(this:deg_to_rad(bank_angle));
radius = speed ^ 2.0 / (11.26 * angle);
rate = 1091.0 * angle / speed;
return {radius, rate};
.
