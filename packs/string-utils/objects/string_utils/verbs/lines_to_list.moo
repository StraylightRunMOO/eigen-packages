@verb string_utils:lines_to_list enlist this none this rxd
@program string_utils:lines_to_list enlist
// $string_utils:lines_to_list/enlist(@stuff) => LIST
// Flatten nested lists into one list. Non-lists are kept as elements.
return $list_utils:flatten(args);
.
