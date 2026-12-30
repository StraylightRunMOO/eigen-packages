@verb command_utils:reading_input this none this rxd
@program command_utils:reading_input
// While input is being read() from a player, return 1. Otherwise return 0.
{who} = args;
return `who.reading_input ! ANY => 0';
.
