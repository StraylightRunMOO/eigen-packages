@verb color_tests:test_parse this none none rxd
@program color_tests:test_parse
s = $color_utils:_parse("<#ff0000>hi");
if (typeof(s) != STR || !index(s, "hi") || index(s, "<#ff0000>"))
  return "parse hex => " + toliteral(s);
endif
s2 = $c:_parse("<red>x");
if (typeof(s2) != STR || !index(s2, "x") || index(s2, "<red>"))
  return "parse name => " + toliteral(s2);
endif
w = $color_utils:wrap("z", "lime");
if (typeof(w) != STR || !index(w, "z"))
  return "wrap => " + toliteral(w);
endif
return 1;
.
