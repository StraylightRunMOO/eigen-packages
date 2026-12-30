@verb color_utils:_parse parse this none this rxd
@program color_utils:_parse
// $color_utils:_parse(s) => STR
// Replace <#RRGGBB> and <cssname> with fg() CSI, then parse_ansi.
{s} = args;
s = `tostr(s) ! ANY => ""';
o = [];
for x in (`pcre_match(s, "<#([a-fA-F0-9]{3,6})>") ! ANY => {}')
  `o[x["0"]["match"]] = fg(from_hex(x["1"]["match"])) ! ANY';
endfor
for x in (`pcre_match(s, "<([A-Za-z][A-Za-z0-9]*)>") ! ANY => {}')
  tag = x["0"]["match"];
  if (maphaskey(o, tag))
    continue;
  endif
  c = this:resolve(x["1"]["match"]);
  if (typeof(c) == INT)
    `o[tag] = fg(c) ! ANY';
  endif
endfor
for c, i in (o)
  `s = replace_all(s, i, c) ! ANY';
endfor
return parse_ansi(s);
.
