@verb list_proto:setadd add this none this rxd
@program list_proto:setadd add
// $list_proto:setadd/add(elt) => LIST
return verb == "add" ? listappend(this, @args) | setadd(this, @args);
.
