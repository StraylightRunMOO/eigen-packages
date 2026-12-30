@verb generic_options:islistof this none this rxd
@program generic_options:islistof
// $generic_options:islistof(value, types) => 0|1
{value, types} = args;
for v in (value)
  if (!this:istype(v, types))
    return 0;
  endif
endfor
return 1;
.
