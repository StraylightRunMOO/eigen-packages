@verb generic_options:parsechoice this none this rxd
@program generic_options:parsechoice
// $generic_options:parsechoice(oname, rawval, assoclist) => {oname, choice} or STR
{oname, rawval, alist} = args;
choices = $list_utils:slice(alist, 1);
errmsg = tostr("Allowed values for this flag: ", $string_utils:english_list(choices, "(??)", " or "));
if (typeof(rawval) == LIST)
  if (length(rawval) != 1)
    return errmsg;
  endif
  rawval = rawval[1];
endif
if (typeof(rawval) != STR)
  return errmsg;
endif
which = {};
for c in (choices)
  if (index(c, rawval) == 1)
    which = {@which, c};
  endif
endfor
if (!which)
  return errmsg;
endif
if (length(which) > 1)
  return tostr(rawval, " is ambiguous.");
endif
return {oname, which[1]};
.
