@verb generic_options:get this none this rxd
@program generic_options:get
// $generic_options:get(options, name) => value
// name present => 1; {name, value} => value; else 0
{options, name} = args;
if (name in options)
  return 1;
endif
if (a = $list_utils:assoc(name, options))
  return a[2];
endif
return 0;
.
