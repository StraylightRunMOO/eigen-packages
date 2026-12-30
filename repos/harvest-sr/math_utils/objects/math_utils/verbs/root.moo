@verb math_utils:root this none this rxd
@program math_utils:root
{root, value} = args;
if (typeof(root) != FLOAT)
  root = tofloat(root);
endif
if (typeof(value) != FLOAT)
  value = tofloat(value);
endif
root = max(2.0, root);
value = max(1.0, value);
return root ^ (1.0 / root * log(value) / log(root));
.
