@verb color_utils:colormap this none this rxd
@program color_utils:colormap
// $color_utils:colormap(kind, t)
// kind: 0/"gray"/"grey" grayscale; 1/"rainbow"/"hsv" hue rainbow; else INT kind
{kind, ?t = 0.5} = args;
if (typeof(kind) == STR)
  k = lowercase(kind);
  if (k in {"gray", "grey", "grayscale", "greyscale"})
    kind = 0;
  endif
  if (k in {"rainbow", "hsv", "hue"})
    kind = 1;
  endif
  if (!(k in {"gray", "grey", "grayscale", "greyscale", "rainbow", "hsv", "hue"}))
    return E_INVARG;
  endif
endif
return colormap(kind, t);
.
