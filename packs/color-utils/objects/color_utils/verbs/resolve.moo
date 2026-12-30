@verb color_utils:resolve this none this rxd
@program color_utils:resolve
// $color_utils:resolve(spec) => INT 0xRRGGBB | $failed_match | ERR
x = args[1];
if (typeof(x) == INT)
  return x;
endif
if (typeof(x) != STR || !x)
  return E_TYPE;
endif
if (x[1] == "#")
  return `from_hex(x) ! ANY => E_INVARG';
endif
key = lowercase(x);
if (maphaskey(this.names, key))
  return this.names[key];
endif
if (length(x) == 3 || length(x) == 6)
  return `from_hex(x) ! ANY => $failed_match';
endif
return $failed_match;
.
