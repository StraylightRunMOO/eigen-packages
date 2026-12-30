@verb proto_tests:test_list this none none rxd
@program proto_tests:test_list
if ({3, 1, 2}:sort() != {1, 2, 3})
  return "sort";
endif
if ({1, 2, 3}:reverse() != {3, 2, 1})
  return "reverse";
endif
if ({{1}, {2, 3}}:flatten() != {1, 2, 3})
  return "flatten";
endif
if ({1, 2}:join("-") != "1-2")
  return "join";
endif
if ({1, 2, 3}:pop() != 3)
  return "pop";
endif
if ({1, 2}:first() != 1 || {1, 2}:last() != 2)
  return "first/last";
endif
if ({1, 2}:add(3) != {1, 2, 3})
  return "add";
endif
return 1;
.
