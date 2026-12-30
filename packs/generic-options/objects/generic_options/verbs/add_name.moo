@verb generic_options:add_name this none this rxd
@program generic_options:add_name
// $generic_options:add_name(name[, isextra]) => 0|1|ERR
{name, ?isextra = 0} = args;
if (!$perm_utils:controls(caller_perms(), this))
  return E_PERM;
elseif (!name || match(name, "[-!+= ]"))
  return E_INVARG;
endif
if (name in this.names)
  if (!isextra)
    return 0;
  endif
  this.names = setremove(this.names, name);
  this.extras = setadd(this.extras, name);
  return 1;
elseif (name in this.extras)
  if (isextra)
    return 0;
  endif
  this.names = setadd(this.names, name);
  this.extras = setremove(this.extras, name);
  return 1;
endif
char = this._namelist[1];
if (isextra)
  this.extras = setadd(this.extras, name);
else
  this.names = setadd(this.names, name);
endif
if (!index(this._namelist, char + name + char))
  this._namelist = tostr(this._namelist, name, char);
endif
return 1;
.
