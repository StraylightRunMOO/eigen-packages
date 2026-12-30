@verb color_tests:test_colormap this none none rxd
@program color_tests:test_colormap
g = $color_utils:colormap(0, 0);
if (g != 0)
  return "gray 0 => " + toliteral(g);
endif
w = $color_utils:colormap("gray", 1);
if (w != from_hex("ffffff"))
  return "gray 1 => " + toliteral(w);
endif
r = $color_utils:colormap("rainbow", 0);
if (typeof(r) != INT)
  return "rainbow => " + toliteral(r);
endif
p = $color_utils:palette();
if (typeof(p) != MAP || !maphaskey(p, "rebeccapurple"))
  return "palette";
endif
b = $color_utils:blend("black", "white", 0.5);
if (typeof(b) != INT)
  return "blend => " + toliteral(b);
endif
return 1;
.
