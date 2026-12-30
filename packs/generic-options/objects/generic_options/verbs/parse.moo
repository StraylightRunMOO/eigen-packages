@verb generic_options:parse this none this rxd
@program generic_options:parse
// $generic_options:parse(words[, ...]) => {oname [, value]} or STR error
// +opt / -opt / !opt / opt=value / opt is value / opt
if (!(words = args[1]))
  return "";
endif
option = words[1];
words = words[2..$];
flag = 0;
if (option && index("-+!", option[1]))
  flag = index("-+!", option[1]);
  option = option[2..$];
endif
rawval = 0;
eq = index(option, "=");
if (eq == 1)
  return "Blank option name?";
endif
if (eq && flag)
  return "Don't give a value if you use +, -, or !";
endif
if (eq && words)
  return $string_utils:from_list(words, " ") + "??";
endif
if (eq)
  rawval = option[eq + 1..$];
endif
if (eq)
  option = option[1..eq - 1];
endif
if (!eq && !option)
  return "Blank option name?";
endif
if (!eq && flag && words)
  return "Don't give a value if you use +, -, or !";
endif
if (!eq && flag)
  rawval = (flag - 1) % 2;
endif
if (!eq && !flag)
  rawval = (words && words[1] == "is") ? words[2..$] | words;
endif
oname = this:_name(strsub(option, "-", "_"));
if (typeof(oname) != STR)
  return tostr(oname == $failed_match ? "Unknown" | "Ambiguous", " option:  ", option);
endif
if (!rawval)
  return rawval == {} ? {oname} | {oname, 0};
endif
try
  return this:("parse_" + oname)(oname, rawval, @args[2..$]);
except (E_VERBNF)
endtry
try
  return this:parsechoice(oname, rawval, this.("choices_" + oname));
except (E_PROPNF)
endtry
if (rawval in {0, "0", {"0"}})
  return {oname, 0};
endif
if (rawval in {1, "1", {"1"}})
  return {oname, 1};
endif
return tostr("Option is a flag, use `+", option, "' or `-", option, "' (or `!", option, "')");
.
