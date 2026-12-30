@verb string_utils:strip_chars this none this rxd
@program string_utils:strip_chars
// $string_utils:strip_chars(string, chars) => STR
// Remove every character that appears in chars.
{subject, stripped} = args;
return strtr(subject, stripped, "");
.
