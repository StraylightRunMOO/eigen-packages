@verb set_proto:union intersection difference this none this rxd
@program set_proto:union intersection difference
// $set_proto:union/intersection/difference(other) => SET
return call_function("set_" + verb, this, args[1]);
.
