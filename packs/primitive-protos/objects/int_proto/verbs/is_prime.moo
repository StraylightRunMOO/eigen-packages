@verb int_proto:is_prime this none this rxd
@program int_proto:is_prime
// $int_proto:is_prime() => 0|1|ERR
return $math_utils:is_prime(this);
.
