@verb set_utils:union this none this rxd
@program set_utils:union
// Returns the set union of all of the lists provided as arguments.
if (!args)
  return {};
endif
{set, @rest} = args;
for l in (rest)
  for x in (l)
    set = setadd(set, x);
  endfor
endfor
return set;
.
