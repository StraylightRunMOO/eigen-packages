@verb edit_options:actual this none this rxd
@program edit_options:actual
// $edit_options:actual(name, value)
// parens => no_parens inverted; noisy_insert => quiet_insert inverted
{oname, value} = args;
if (oname == "parens")
  return {{"no_parens", !value}};
endif
if (oname == "noisy_insert")
  return {{"quiet_insert", !value}};
endif
return {{oname, value}};
.
