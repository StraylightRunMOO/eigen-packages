@verb convert_utils:C_to_K degC_to_degK this none this rxd
@program convert_utils:C_to_K degC_to_degK
// :C_to_K (INT|FLOAT <Celcius>) => FLOAT <Kelvin>
// This verb converts Celcius degrees to Kelvin degrees.
return tofloat(args[1]) + 273.0;
.
