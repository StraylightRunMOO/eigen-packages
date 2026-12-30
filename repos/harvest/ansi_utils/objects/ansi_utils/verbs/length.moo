@verb ansi_utils:length this none this rxd
@program ansi_utils:length
return length(index(a = args[1], "[") ? this:delete(a) | a);
.
