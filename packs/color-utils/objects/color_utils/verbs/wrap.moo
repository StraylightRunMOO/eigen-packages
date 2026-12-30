@verb color_utils:wrap this none this rxd
@program color_utils:wrap
// $color_utils:wrap(text, spec) => text wrapped in fg(spec) ... reset
{text, spec} = args;
c = this:resolve(spec);
if (typeof(c) != INT)
  return c;
endif
return tostr(fg(c), text, parse_ansi("[normal]"));
.
