@verb list_utils:build_alist this none this rxd
@program list_utils:build_alist
// $list_utils:build_alist(list, n) => LIST|ERR
// Group a flat list into n-tuples. E_RANGE if length is not a multiple of n.
{olist, interval} = args;
if ((tot = length(olist)) % interval)
  return E_RANGE;
endif
nlist = {};
d = 1;
while (d <= tot)
  nlist = {@nlist, olist[1..interval]};
  olist[1..interval] = {};
  d = d + interval;
endwhile
return nlist;
.
