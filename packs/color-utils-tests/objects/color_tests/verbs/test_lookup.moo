@verb color_tests:test_lookup this none none rxd
@program color_tests:test_lookup
if ($color_utils:lookup("red") != from_hex("ff0000"))
  return "red => " + toliteral($color_utils:lookup("red"));
endif
if ($color_utils:lookup("RED") != $color_utils:lookup("red"))
  return "case";
endif
if ($color_utils:resolve("#00ff00") != from_hex("00ff00"))
  return "hex";
endif
if ($c != $color_utils)
  return "$c alias => " + toliteral($c);
endif
if (`$color ! ANY => #-1' != $color_utils)
  return "$color alias";
endif
if ($color_utils:to_hex("blue") != "0000ff")
  return "to_hex blue => " + toliteral($color_utils:to_hex("blue"));
endif
return 1;
.
