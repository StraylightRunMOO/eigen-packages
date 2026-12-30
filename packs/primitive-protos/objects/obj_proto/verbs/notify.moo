@verb obj_proto:notify this none this rxd
@program obj_proto:notify
// $obj_proto:notify(@text) => none
// Eigen does not dispatch object verbs through $obj_proto; this is for
// connections parented here, matching SR's un-logged-in connection parent.
notify(this, @args);
.
