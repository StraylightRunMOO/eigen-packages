@verb proto_tests:test_int this none none rxd
@program proto_tests:test_int
if (!4:is_even() || 4:is_odd())
  return "even/odd 4";
endif
if (!3:is_odd() || 3:is_even())
  return "even/odd 3";
endif
if (12:gcd(8) != 4)
  return "gcd";
endif
if (65:chr() != "A")
  return "chr => " + toliteral(65:chr());
endif
if (2:up_to(4) != {2, 3, 4})
  return "up_to";
endif
if (4:down_to(2) != {4, 3, 2})
  return "down_to";
endif
if (!5:is_int() || 5:is_str())
  return "is_int/is_str";
endif
return 1;
.
