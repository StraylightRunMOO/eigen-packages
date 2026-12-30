@verb pkg:update this none none rxd
@program pkg:update
// $pkg:update
"update(name [, opts]) — git_ff_pull when the install has a repo path, then snap_apply.";
name = tostr(args[1]);
opts = length(args) >= 2 && typeof(args[2]) == MAP ? args[2] | [];
pkgs = `#0.eigen_packages ! ANY => []';
rec = typeof(pkgs) == MAP ? `pkgs[name] ! ANY => 0' | 0;
path = typeof(rec) == MAP ? `rec["path"] ! ANY => name' | name;
if (typeof(path) != STR || !path)
  path = name;
endif
if (this:has_git())
  h = `call_function("git_open", path) ! ANY => 0';
  if (typeof(h) == INT)
    r = `call_function("git_ff_pull", h) ! ANY => 0';
    `call_function("git_close", h) ! ANY => 0';
    if (typeof(r) != MAP)
      return ["ok" -> 0, "errors" -> {tostr("git_ff_pull: ", r)}];
    endif
    if (!r["ok"])
      return r;
    endif
    extra = ["path" -> path];
    if (maphaskey(r, "head"))
      extra["head"] = r["head"];
    endif
    if (typeof(rec) == MAP && maphaskey(rec, "origin"))
      extra["origin"] = rec["origin"];
    endif
    return this:install_local(path, opts, {}, extra);
  endif
endif
return this:install_local(name, opts, {});
.
