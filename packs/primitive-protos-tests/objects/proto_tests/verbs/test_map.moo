@verb proto_tests:test_map this none none rxd
@program proto_tests:test_map
m = ["a" -> 1, "b" -> 2];
k = m:keys();
if (!( "a" in k) || !("b" in k) || length(k) != 2)
  return "keys => " + toliteral(k);
endif
if (!m:has("a") || m:has("z"))
  return "has";
endif
inv = ["a" -> 1]:invert();
if (inv[1] != "a")
  return "invert => " + toliteral(inv);
endif
return 1;
.
