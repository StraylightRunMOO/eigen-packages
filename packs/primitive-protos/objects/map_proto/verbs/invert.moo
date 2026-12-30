@verb map_proto:invert this none this rxd
@program map_proto:invert
// $map_proto:invert() => MAP
// Swap keys and values. Duplicate values keep the last key.
out = [];
for v, k in (this)
  out[v] = k;
endfor
return out;
.
