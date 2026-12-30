@verb generic_options:istype this none this rxd
@program generic_options:istype
// $generic_options:istype(value, types) => 0|1
{value, types} = args;
if ((vtype = typeof(value)) in types)
  return 1;
endif
if (vtype != LIST)
  return 0;
endif
for t in (types)
  if (typeof(t) == LIST && this:islistof(value, t))
    return 1;
  endif
endfor
return 0;
.
