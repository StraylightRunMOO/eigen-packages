@verb string_utils:string_from_type type_from_string this none this rxd
@program string_utils:string_from_type type_from_string
// $string_utils:string_from_type(TYPE) / :type_from_string("STR") => STR|INT
// Name <-> typeof code. Unknown name => -1; unknown type => "".
if (verb == "type_from_string")
  s = uppercase(tostr(args[1]));
  if (s == "INT")
    return INT;
  elseif (s == "OBJ")
    return OBJ;
  elseif (s == "STR")
    return STR;
  elseif (s == "ERR")
    return ERR;
  elseif (s == "LIST")
    return LIST;
  elseif (s == "FLOAT")
    return FLOAT;
  elseif (s == "MAP")
    return MAP;
  endif
  return -1;
endif
t = args[1];
if (t == INT)
  return "INT";
elseif (t == OBJ)
  return "OBJ";
elseif (t == STR)
  return "STR";
elseif (t == ERR)
  return "ERR";
elseif (t == LIST)
  return "LIST";
elseif (t == FLOAT)
  return "FLOAT";
elseif (t == MAP)
  return "MAP";
endif
return "";
.
