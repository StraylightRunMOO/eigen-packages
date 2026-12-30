@verb generic_options:set this none this rxd
@program generic_options:set
// $generic_options:set(options, oname, value) => revised list or STR error
{options, oname, value} = args;
if (!(oname in this.names || oname in this.extras))
  return "Unknown option:  " + oname;
endif
if (typeof(value) == ERR)
  return "Error value";
endif
if (value || typeof(value) == OBJ)
  checked = 0;
  try
    c = this:("check_" + oname)(value);
    if (typeof(c) == STR)
      return c;
    endif
    value = c[1];
    checked = 1;
  except (E_VERBNF)
  endtry
  if (!checked)
    try
      t = this.("type_" + oname);
      if (!this:istype(value, t))
        return $string_utils:capitalize(this:desc_type(t) + " value expected.");
      endif
      checked = 1;
    except (E_PROPNF)
    endtry
  endif
  if (!checked)
    try
      choices = this.("choices_" + oname);
      if (!$list_utils:assoc(value, choices))
        return tostr("Allowed values: ", $string_utils:english_list($list_utils:slice(choices, 1), "(??)", " or "));
      endif
      checked = 1;
    except (E_PROPNF)
    endtry
  endif
  if (!checked && !value)
    return "Non-object value expected.";
  endif
  if (!checked)
    value = 1;
  endif
endif
nvlist = {{oname, value}};
if (!(oname in this.names))
  nvlist = this:actual(oname, value);
endif
if (typeof(nvlist) != LIST || !nvlist)
  return nvlist || "Not implemented.";
endif
for nv in (nvlist)
  {oname, value} = nv;
  i = oname in options || $list_utils:iassoc(oname, options);
  if (i && !value && typeof(value) != OBJ)
    options[i..i] = {};
  endif
  if (i && (value || typeof(value) == OBJ) && value == 1)
    options[i] = oname;
  endif
  if (i && (value || typeof(value) == OBJ) && value != 1)
    options[i] = {oname, value};
  endif
  if (!i && (value || typeof(value) == OBJ))
    options = {value == 1 ? oname | {oname, value}, @options};
  endif
endfor
return options;
.
