@verb set_utils:intersection this none this rxd
@program set_utils:intersection
// $set_utils:intersection(@sets) => LIST
// Elements in every argument. {} if no args. Walks the shorter list each pair.
if (length(args) < 2)
  return args ? args[1] | {};
endif
return intersection(@args);
.
