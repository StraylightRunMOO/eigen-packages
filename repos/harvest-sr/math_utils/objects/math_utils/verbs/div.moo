@verb math_utils:div this none this rxd
@program math_utils:div
// div(INT n, INT d) => q such that n = dq + r and  (0<=r<d if d>0, -d<r<=0 if d<0).
return this:divmod(@args)[1];
.
