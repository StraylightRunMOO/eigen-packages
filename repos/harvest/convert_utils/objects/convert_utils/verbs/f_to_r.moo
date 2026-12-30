@verb convert_utils:F_to_R degF_to_degR this none this rxd
@program convert_utils:F_to_R degF_to_degR
// :F_to_R (INT|FLOAT <Fahrenheit>) => FLOAT <Rankine>
// This verb converts Fahrenheit degrees to Rankine degrees.
return tofloat(args[1]) + 459.67;
.
