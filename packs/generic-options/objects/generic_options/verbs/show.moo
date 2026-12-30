@verb generic_options:show this none this rxd
@program generic_options:show
// $generic_options:show(options, name or list of names) => LIST of STR
name = args[2];
if (typeof(name) == LIST)
  text = {};
  for n in (name)
    text = {@text, @this:show(args[1], n, @args[3..$])};
  endfor
  return text;
endif
if (!(name in this.names || name in this.extras))
  return {"Unknown option:  " + name};
endif
value = 0;
desc = {"not documented"};
got = 0;
try
  r = this:("show_" + name)(@args);
  value = r[1];
  desc = r[2];
  got = 1;
except (E_VERBNF)
endtry
if (!got)
  try
    docs = this.("show_" + name);
    value = this:get(args[1], name);
    if (value in {0, 1})
      desc = docs[value + 1];
      if (typeof(desc) == STR)
        desc = {desc};
      endif
      got = 1;
    endif
  except (E_PROPNF)
  endtry
endif
if (!got)
  try
    choices = this.("choices_" + name);
    value = this:get(args[1], name);
    if (!value)
      desc = choices[1][2];
      got = 1;
    endif
    if (value && !(a = $list_utils:assoc(value, choices)))
      return {name + " has unexpected value " + toliteral(value)};
    endif
    if (value && (a = $list_utils:assoc(value, choices)))
      desc = a[2];
      got = 1;
    endif
  except (E_PROPNF)
  endtry
endif
if (!got)
  if (name in this.extras)
    return {name + " not documented"};
  endif
  value = this:get(args[1], name);
  desc = {"not documented"};
  if (typeof(value) in {LIST, STR})
    desc = {toliteral(value), @desc};
    value = "";
  endif
endif
if (typeof(desc) == STR)
  desc = {desc};
endif
which = " " + name;
if (value in {0, 1})
  which = "-+"[value + 1] + name;
endif
if (!(value in {0, 1}) && typeof(value) in {OBJ, STR, INT} && value != "")
  which = tostr(" ", name, "=", value);
endif
show = {$string_utils:left(which + "  ", this.namewidth) + desc[1]};
for i in [2..length(desc)]
  show = {@show, $string_utils:space(this.namewidth) + desc[i]};
endfor
return show;
.
