@verb str_proto:capitalize capitalize_first this none this rxd
@program str_proto:capitalize capitalize_first
// $str_proto:capitalize() capitalizes each word; :capitalize_first only the first character.
return verb == "capitalize_first" ? capitalize_first(this) | capitalize(this);
.
