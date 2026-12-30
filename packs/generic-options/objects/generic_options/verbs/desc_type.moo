@verb generic_options:desc_type this none this rxd
@program generic_options:desc_type
// $generic_options:desc_type(types) => STR
nlist = {};
for t in (args[1])
  if (typeof(t) == LIST)
    nlist = {@nlist, length(t) > 1 ? tostr("(", this:desc_type(t), ")-list") | tostr(this:desc_type(t), "-list")};
  endif
  if (typeof(t) != LIST && t == INT)
    nlist = {@nlist, "number"};
  endif
  if (typeof(t) != LIST && t == OBJ)
    nlist = {@nlist, "object"};
  endif
  if (typeof(t) != LIST && t == STR)
    nlist = {@nlist, "string"};
  endif
  if (typeof(t) != LIST && t == LIST)
    nlist = {@nlist, "list"};
  endif
  if (typeof(t) != LIST && t == FLOAT)
    nlist = {@nlist, "float"};
  endif
  if (typeof(t) != LIST && t == MAP)
    nlist = {@nlist, "map"};
  endif
  if (typeof(t) != LIST && t != INT && t != OBJ && t != STR && t != LIST && t != FLOAT && t != MAP)
    return "Bad type list";
  endif
endfor
return $string_utils:english_list(nlist, "nothing", " or ");
.
