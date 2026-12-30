@verb proto_tests:test_str this none none rxd
@program proto_tests:test_str
if ("hello":uppercase() != "HELLO")
  return "uppercase";
endif
if ("HELLO":lowercase() != "hello")
  return "lowercase";
endif
if ("  x  ":trim() != "x")
  return "trim";
endif
if ("a b c":explode() != {"a", "b", "c"})
  return "explode";
endif
if ("ab":reverse() != "ba")
  return "reverse";
endif
if ("EigenMOO":len() != 8)
  return "len";
endif
if (!"foo":starts_with("fo") || !"foo":ends_with("oo"))
  return "starts/ends";
endif
if ("hi":typeof_proto() != $str_proto)
  return "typeof_proto str";
endif
return 1;
.
