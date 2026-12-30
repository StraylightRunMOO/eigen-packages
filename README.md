# EigenMOO packages

This repository contains the MooPack catalog, package manager softcode, harvested source packages, and the eigenboot database. See [packs/README.md](packs/README.md) for the catalog and package workflows. The EigenMOO server is maintained separately at https://github.com/StraylightRunMOO/EigenMOO.

## Use with EigenMOO

Clone this repository into the server working directory as `eigen-packages`, or set `EIGENMOO_PACKAGE_CATALOG` to the absolute or working-directory-relative path to this checkout's `packs` directory. The server resolves bare package names there. Run `EIGENMOO_PACKAGES_DIR=/path/to/eigen-packages scripts/run_smoke.sh eigenboot` from the server checkout to exercise the catalog against a scratch copy of the included database.

The repository holds many packs, so its root is not itself a MooPack. With the Git extension enabled, clone it using `git_clone` into the server's Git sandbox (for example, `git_clone("https://github.com/StraylightRunMOO/eigen-packages.git", "eigen-packages")`), then set the server process's catalog path to `repos/eigen-packages/packs`. Allow `github.com` in `$server_options.git_allow_hosts` for network clones. The catalog path can be configured before starting the server, even if the clone is created later.

Host Git uses its own SSH configuration. The MOO Git extension uses libgit2 and does not read this repository's `core.sshCommand`: its clone option `ssh_key` names an unencrypted key file inside the Git sandbox. Never commit keys to this repository. Fetch/pull and push currently do not accept credentials through the MOO builtins, so authenticated remote operations require separate work.
