

# Stop if `link` is a directory, or if it exists and `force` is not set.
def assert-link-path [link: string, force: bool] {
  # `path type` does not follow symlinks, so a symlink to a directory is "symlink".
  let type = $link | path type | default ""
  if $type == "" { return }

  if $type == "dir" {
    error make -u { msg: $"($link) is a directory" }
  }

  if not $force {
    error make -u { msg: $"($link) already exists, use --force to replace it" }
  }
}

type LinkTarget = record<link: path, target: path>

# Create a symbolic link at `link` that points to `target`. Missing parent directories of `link` are created.
export def symlink [
  link: path # Path of the new link
  target: string # Path the link points to. A relative path is relative to the directory of `link`.
  --force (-f) # Replace a file or link that is already at `link`
  --dangling (-d) # Allow a target that does not exist
]: nothing -> LinkTarget {
  if $nu.os-info.family != "unix" {
    error make -u { msg: "symlink is only implemented for unix systems" }
  }

  let link = $link | path expand --no-symlink
  # A `path` parameter becomes absolute, which would break relative targets, so expand only `~`.
  let target = if ($target | str starts-with "~") { $target | path expand --no-symlink } else { $target }

  if not $dangling and not ($link | path dirname | path join $target | path exists) {
    error make -u { msg: $"target ($target) does not exist relative to ($link | path dirname), use --dangling to allow it" }
  }

  assert-link-path $link $force
  mkdir ($link | path dirname)

  let flags = if $force { [-f -n] } else { [] }
  ^ln -s ...$flags $target $link

  { link: $link, target: $target }
}

# Create a hard link at `link` to the existing file `target`. Missing parent directories of `link` are created.
export def hardlink [
  link: path # Path of the new link
  target: path # Existing file to link to
  --force (-f) # Replace a file that is already at `link`
]: nothing -> LinkTarget {
  if $nu.os-info.family != "unix" {
    error make -u { msg: "hardlink is only implemented for unix systems" }
  }

  let link = $link | path expand --no-symlink
  let target = $target | path expand

  assert-link-path $link $force
  mkdir ($link | path dirname)

  let flags = if $force { [-f] } else { [] }
  ^ln ...$flags $target $link

  { link: $link, target: $target }
}
