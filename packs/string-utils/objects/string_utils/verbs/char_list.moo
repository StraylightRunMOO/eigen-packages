@verb string_utils:char_list this none this rxd
@program string_utils:char_list
// $string_utils:char_list(string) => LIST
// String as a list of characters. "abad" => {"a", "b", "a", "d"}.
s = args[1];
out = {};
for i in [1..length(s)]
  out = {@out, s[i]};
endfor
return out;
.
