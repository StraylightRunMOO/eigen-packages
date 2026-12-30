@verb seq_utils:from_list this none this rxd
@program seq_utils:from_list
// :fromlist(list) => corresponding sequence.
return this:from_sorted_list($list_utils:sort(args[1]));
.
