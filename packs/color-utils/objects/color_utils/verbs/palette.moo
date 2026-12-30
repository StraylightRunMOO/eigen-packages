@verb color_utils:palette this none this rxd
@program color_utils:palette
// $color_utils:palette([name]) => MAP of name -> INT (default CSS names)
// $c:*(s) on SR dumped a named palette; EigenCore ships one compact map.
{?s = ""} = args;
if (s == "" || s == "css" || s == "names")
  return this.names;
endif
try
  return this.(s);
except (E_PROPNF)
  return E_PROPNF;
endtry
.
