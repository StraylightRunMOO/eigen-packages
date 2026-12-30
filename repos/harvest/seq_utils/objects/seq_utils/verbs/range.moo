@verb seq_utils:range this none this rxd
@program seq_utils:range
// :range(start,end) => sequence corresponding to [start..end] range
return (start = args[1]) <= (end = args[2]) ? {start, end + 1} | {};
.
