@verb generic_proto:is_int is_float is_str is_err is_list is_map is_set is_obj is_call is_complex this none this rxd
@program generic_proto:is_int is_float is_str is_err is_list is_map is_set is_obj is_call is_complex
// $generic_proto:is_*() => 0|1
// Type predicates. this is the primitive value.
t = typeof(this);
if (verb == "is_int")
  return t == INT;
elseif (verb == "is_float")
  return t == FLOAT;
elseif (verb == "is_str")
  return t == STR;
elseif (verb == "is_err")
  return t == ERR;
elseif (verb == "is_list")
  return t == LIST;
elseif (verb == "is_map")
  return t == MAP;
elseif (verb == "is_obj")
  return t == OBJ;
elseif (verb == "is_call")
  return t == CALL;
elseif (verb == "is_complex")
  return t == COMPLEX;
endif
return t == typeof(to_set({}));
.
