@verb list_proto:pop this none this rxd
@program list_proto:pop
// $list_proto:pop() => ANY
// Primitive this is not mutated; return the last element, or 0 if empty.
return this ? this[$] | 0;
.
