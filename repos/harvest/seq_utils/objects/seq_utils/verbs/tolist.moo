@verb seq_utils:tolist this none this rxd
@program seq_utils:tolist
seq = args[1];
if (!seq)
  return {};
elseif (length(seq) % 2)
  seq = {@seq, $minint};
endif
.
