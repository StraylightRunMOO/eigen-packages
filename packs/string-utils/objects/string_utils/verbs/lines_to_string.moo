@verb string_utils:lines_to_string this none this rxd
@program string_utils:lines_to_string
// $string_utils:lines_to_string(@stuff) => STR
// Concatenate nested lists/strings into one string.
flat = $list_utils:flatten(args);
return flat ? tostr(@flat) | "";
.
