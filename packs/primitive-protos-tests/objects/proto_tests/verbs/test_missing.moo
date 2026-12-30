@verb proto_tests:test_missing this none none rxd
@program proto_tests:test_missing
r = `"foo":no_such_proto_verb() ! ANY';
if (typeof(r) != ERR || r != E_VERBNF)
  return "missing verb => " + toliteral(r);
endif
return 1;
.
