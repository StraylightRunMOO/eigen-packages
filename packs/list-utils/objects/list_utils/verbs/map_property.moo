@verb list_utils:map_prop*erty this none this rxd
@program list_utils:map_prop*erty
// $list_utils:map_property/map_prop(objlist, prop) => LIST
// obj.(prop) for each object in objlist.
set_task_perms(caller_perms());
{objs, prop} = args;
strs = {};
for foo in (objs)
  strs = {@strs, foo.(prop)};
endfor
return strs;
.
