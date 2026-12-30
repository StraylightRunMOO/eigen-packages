@verb list_utils:map_verb this none this rxd
@program list_utils:map_verb
// $list_utils:map_verb(objlist, verb, @args) => LIST
// o:verb(@args) for each object o in objlist.
set_task_perms(caller_perms());
{objs, vrb, @rest} = args;
strs = {};
for o in (objs)
  strs = {@strs, o:(vrb)(@rest)};
endfor
return strs;
.
