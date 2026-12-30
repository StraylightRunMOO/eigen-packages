@verb generic_options:_name this none this rxd
@program generic_options:_name
// $generic_options:_name(string) => full name | $failed_match | $ambiguous_match
string = args[1];
if (string in this.names || string in this.extras)
  return string;
endif
char = (namestr = this._namelist)[1];
if (!(i = index(namestr, char + string)))
  return $failed_match;
elseif (i != rindex(namestr, char + string))
  return $ambiguous_match;
else
  j = index(namestr[i + 1..$], char);
  return namestr[i + 1..i + j - 1];
endif
.
