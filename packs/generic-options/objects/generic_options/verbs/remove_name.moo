@verb generic_options:remove_name this none this rxd
@program generic_options:remove_name
// $generic_options:remove_name(name) => 0|1|ERR
if (!$perm_utils:controls(caller_perms(), this))
  return E_PERM;
endif
name = args[1];
if (!(name in this.names || name in this.extras))
  return 0;
endif
char = this._namelist[1];
this._namelist = strsub(this._namelist, char + name + char, char);
this.names = setremove(this.names, name);
this.extras = setremove(this.extras, name);
return 1;
.
