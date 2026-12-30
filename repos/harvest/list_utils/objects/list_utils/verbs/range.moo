@verb list_utils:range this none this rxd
@program list_utils:range
// :range([m,]n) => {m,m+1,...,n}
{?m = 1, n} = args;
ret = {};
for k in [m..n]
  ret = {@ret, k};
endfor
return ret;
.
