@verb code_utils:toobj this none this rxd
@program code_utils:toobj
// :toobj(objectid as string) => objectid
return match(s = args[1], "^ *#[-+]?[0-9]+ *$") ? toobj(s) | E_TYPE;
.
