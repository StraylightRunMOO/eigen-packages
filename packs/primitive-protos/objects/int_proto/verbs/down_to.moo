@verb int_proto:down_to this none this rxd
@program int_proto:down_to
// $int_proto:down_to(n) => LIST
// Inclusive range this..n stepping -1. {} if this < n.
n = args[1];
return this >= n ? range(this, n, -1) | {};
.
