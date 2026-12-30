@verb list_utils:append this none this rxd
@program list_utils:append
// $list_utils:append(@lists) => LIST
// Concatenate all argument lists.
l = {};
for a in (args)
  l = {@l, @a};
endfor
return l;
.
