
# climb up the directory tree from a given path
@example "Show the root of the current git repo" { pwd | path climb | where { $in | path join .git | path exists } | first }
export def "path climb" [] : path -> list<path> {
  path expand -n -s
  | path split
  | reduce -f [] { |dir, acc|
      let this = $acc | last | default "" | path join $dir
      $acc | append $this
    }
  | reverse
}

# An os-independent symlink creation command
export def symlink [
  link_name: string
  target: string
  --force (-f) # If the $link_name file already exists, then unlink it so that the link may occur.
] {
  match $nu.os-info.name {
    "macos" | "linux" => {
      let extra_params = [
        (if $force {"-f"})
      ] | where $it != null

      ^ln -s ...$extra_params $target $link_name
    }
    _ => {
      error make -u {
        msg: $"symlink command not implemented for this OS: ($nu.os-info.name)"
      }
    }
  }
}

# An os-independent hardlink creation command
export def hardlink [
  link_name: string
  target: string
  --force (-f) # If the $link_name file already exists, then unlink it so that the link may occur.
] {
  match $nu.os-info.name {
    "macos" | "linux" => {
      let extra_params = [
        (if $force {"-f"})
      ] | where $it != null

      ^ln -s ...$extra_params $target $link_name
    }
    _ => {
      error make -u {
        msg: $"hardlink command not implemented for this OS: ($nu.os-info.name)"
      }
    }
  }
}
