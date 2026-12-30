@verb str_proto:replace_first replace_last replace_all this none this rxd
@program str_proto:replace_first replace_last replace_all
// $str_proto:replace_first/replace_last/replace_all(what, with) => STR
return call_function(verb, this, @args);
.
