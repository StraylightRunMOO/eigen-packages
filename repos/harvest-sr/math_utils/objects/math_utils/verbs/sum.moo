@verb math_utils:sum this none this rxd
@program math_utils:sum
// :sum(INT|FLOAT num, num, num ...) => Total of all arguments added together.
// :sum({num, num, num, ...}) will also work.
total = typeof(typeof(x = args[1]) == LIST ? x[1] | x) == INT ? 0 | 0.0;
for number in (typeof(x) == LIST ? x | args)
  total = total + number;
endfor
return total;
.
