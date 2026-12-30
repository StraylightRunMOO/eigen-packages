@verb generic_proto:typeof_proto this none this rxd
@program generic_proto:typeof_proto
// $generic_proto:typeof_proto() => OBJ
// Prototype object for typeof(this). Keys are MOO type constants (not Toast numbers).
t = typeof(this);
m = [
  INT -> $int_proto,
  FLOAT -> $float_proto,
  STR -> $str_proto,
  LIST -> $list_proto,
  MAP -> $map_proto,
  ERR -> $err_proto,
  OBJ -> $obj_proto,
  CALL -> $call_proto,
  COMPLEX -> $complex_proto
];
m[typeof(to_set({}))] = $set_proto;
return `m[t] ! ANY => #-1';
.
