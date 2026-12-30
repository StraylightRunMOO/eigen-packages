@verb seq_utils:contains this none this rxd
@program seq_utils:contains
// :contains(seq,elt) => true iff elt is in seq.
return ($list_utils:find_insert(@args) + 1) % 2;
.
