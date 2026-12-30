@verb string_utils:strip_binary this none this rxd
@program string_utils:strip_binary
{decode} = args;
decoded = "";
for x in (decode_binary(decode))
  if (typeof(x) == STR)
    decoded = decoded + x;
  endif
endfor
return decoded;
.
