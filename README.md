# Home config

This repo holds the dotfiles that I share between my machines: my personal Linux PC and my work Mac. [symsync](https://github.com/palani-johnson/symsync) links them into place, as defined in [symsync.toml](symsync.toml). Nix config is not in this repo.

Clone this repo to `~/Config/home-config`. On the work Mac, `~/Config/qlik-mac-config` adds the Mac-only files.

## Dotfiles

Each tool has its own top-level directory, and each directory is one symsync package. A file links to the same relative path in the package target, so `nushell/config.nu` links to `~/.config/nushell/config.nu`. Symsync uses live links, so an edit in the repo or from the app shows in both places.

To see what symsync will change, run `just plan`. To apply the changes, run `just sync`. To check the health of every link, run `symsync status`.

Symsync links only files that git tracks, so add a new file to git before you run `just sync`.

To add a tool, create a directory for it, move its config files into the directory, and add a package to `symsync.toml`:

```toml
[[packages.<tool>.links]]
target = "~/.config/<tool>"
```

Remove the original files from their old location before you run `just sync`, because symsync does not overwrite files that it does not own. If an app replaces a link with a regular file, `symsync adopt <path>` moves the file back into the repo and restores the link.

## Machine-specific settings

The shared files load optional machine files that are not in this repo. Another repo (for example `qlik-mac-config`) can link them into place with its own symsync packages.

- git: `~/.config/git/machine`, included last, so it can override the shared values (for example `user.email`).
- ssh: every file in `~/.ssh/config.d/`, included first, because ssh uses the first value that it finds.
- Ghostty: `~/.config/ghostty/machine.ghostty`, loaded after the shared config.
- npm: npm has no include, so set `NPM_CONFIG_GLOBALCONFIG` to a machine file. npm reads it in addition to the shared `npmrc`.
- nushell: set `NU_PROMPT_DIR` to the nu-prompt checkout when it is not in `~/Projects/nu-prompt`.

## Dependencies

Some config files expect these tools: `nu`, `fish` (nushell completions), `bat` (git pager), and [nu-prompt](https://github.com/palani-johnson/nu-prompt).
