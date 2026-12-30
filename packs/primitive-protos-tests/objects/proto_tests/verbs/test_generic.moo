@verb proto_tests:test_generic this none none rxd
@program proto_tests:test_generic
if (length("ab") != 2 || "ab":length() != 2)
  return "length str";
endif
if ({1, 2}:length() != 2)
  return "length list";
endif
j = {1, 2}:to_json();
if (typeof(j) != STR || !index(j, "1"))
  return "to_json => " + toliteral(j);
endif
if (valid($generic_proto) && !isa($str_proto, $generic_proto))
  return "str parent";
endif
if (!isa($int_proto, $generic_proto) || !isa($list_proto, $generic_proto))
  return "int/list parent";
endif
if (!valid($set_proto) || !valid($call_proto) || !valid($complex_proto) || !valid($obj_proto))
  return "stub protos missing";
endif
return 1;
.
