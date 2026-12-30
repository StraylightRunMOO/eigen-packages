@verb math_utils:stats this none this rxd
@program math_utils:stats
{sum, mean, variance, skewness, kurtosis} = stats(@args);
o = [];
o["sum"] = sum;
o["mean"] = mean;
o["variance"] = variance;
o["skewness"] = skewness;
o["kurtosis"] = kurtosis;
o["std"] = sqrt(variance);
o["min"] = min(@args);
o["max"] = max(@args);
return o;
.
