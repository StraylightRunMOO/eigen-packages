@verb list_utils:setremove_all this none this rxd
@program list_utils:setremove_all
// :setremove_all(set,elt) => set with *all* occurences of elt removed
{set, what} = args;
while (w = what in set)
  set[w..w] = {};
endwhile
return set;
.
