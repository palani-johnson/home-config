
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
