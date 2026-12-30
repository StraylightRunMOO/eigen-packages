@verb obj_proto:huh any any any rxd
@program obj_proto:huh
// $obj_proto:huh
// Eigen does not dispatch object verbs through $obj_proto; kept for SR parity.
if (valid(`$command_utils ! ANY => #-1'))
  return $command_utils:do_huh(verb, args);
endif
return 0;
.
