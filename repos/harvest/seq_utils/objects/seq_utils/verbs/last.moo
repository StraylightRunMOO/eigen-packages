@verb seq_utils:last this none this rxd
@program seq_utils:last
return (seq = args[1]) ? length(seq) % 2 ? $minint - 1 | seq[$] - 1 | E_NONE;
.
