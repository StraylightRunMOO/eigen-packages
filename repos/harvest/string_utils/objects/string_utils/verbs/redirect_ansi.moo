@verb string_utils:redirect_ansi left right center centre columnize columnise space this none this rx
@program string_utils:redirect_ansi left right center centre columnize columnise space
// ...redirects verbs to $ansi_utils...
if (verb == "redirect_ansi")
elseif (valid(au = $ansi_utils))
  return au:(verb)(@args);
else
  return this:(verb + "(noansi)")(@args);
endif
.
