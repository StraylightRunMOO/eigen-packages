@verb lock_utils:canonicalize_spaces this none this rxd
@program lock_utils:canonicalize_spaces
name = args[1];
while (index(name, "  "))
  name = strsub(name, "  ", " ");
endwhile
return name;
.
