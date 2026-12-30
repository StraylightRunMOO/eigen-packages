@verb int_proto:up_to this none this rxd
@program int_proto:up_to
// $int_proto:up_to(n) => LIST
// Inclusive range this..n. {} if this > n. No lambdas.
n = args[1];
return this <= n ? range(this, n) | {};
.
