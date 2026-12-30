@verb list_proto:first last this none this rxd
@program list_proto:first last
// $list_proto:first/last() => ANY|0
if (!this)
  return 0;
endif
return verb == "first" ? this[1] | this[$];
.
