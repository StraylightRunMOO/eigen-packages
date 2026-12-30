@verb string_utils:capitalize capitalise this none this rxd
@program string_utils:capitalize capitalise
// capitalizes its argument.
if ((string = args[1]) && (i = index("abcdefghijklmnopqrstuvwxyz", string[1], 1)))
  string[1] = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"[i];
endif
return string;
.
