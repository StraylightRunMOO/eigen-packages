@verb match_utils:init_for_core this none this rxd
@program match_utils:init_for_core
if (caller_perms().wizard)
  pass(@args);
  this.matching_room = $nothing;
endif
.
