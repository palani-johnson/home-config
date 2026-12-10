use std/util null_device
use modules *

$env.config = {
  show_banner: false
  highlight_resolved_externals: true

  ls: {
    use_ls_colors: true
    clickable_links: true
  }

  buffer_editor: "code"

  history: {
    file_format: sqlite
    max_size: 100_000
    sync_on_enter: true
    isolation: true
  }

  table: {
    mode: "rounded"
    index_mode: "auto"
  }
}

$env.LS_COLORS = ""

$env.PAGER = "bat --style=plain --paging=never"
$env.GIT_PAGER = "bat --style=plain --paging=never"
$env.BAT_PAGER = ""  # prevents bat from using its own pager
$env.SLACK_USERNAME = "palani.johnson"
$env.GITHUB_USERNAME = "palani-johnson"

# CMD duration pre-prompt hook
$env.config.hooks.pre_prompt = [
  {
    match $env.CMD_DURATION_MS {
      "0823" => {
        print -n (ansi green) $"Nushell v($env.NU_VERSION), startup took ($nu.startup-time)" (ansi reset)
      }
      _ => {
        let duration = $env.CMD_DURATION_MS | into duration --unit ms

        if $duration >= 5sec {
          print -n (ansi yellow) $"took ($duration)" (ansi reset)
        }
      }
    }
  }
]

# Configure prompt
use nu-prompt
nu-prompt init

# Set up environment variable conversions
$env.ENV_CONVERSIONS.XDG_DATA_DIRS = {
  from_string: { |s| $s | split row (char esep) | path expand --no-symlink }
  to_string: { |v| $v | path expand --no-symlink | str join (char esep) }
}

##
## Custom completions
##

def fish-completer [spans: list<string>] {
  let escaped = $spans | str replace --all "'" "\\'" | str join ' '

  fish --command $"complete '--do-complete=($escaped)'"
  | from tsv --flexible --noheaders --no-infer
  | rename value description
  | upsert value { |row|
      let val = $row.value

      # Check if quoting is needed on the ORIGINAL value
      let need_quote = ['\' ',' '[' ']' '(' ')' ' ' '\t' "'" '"' "`"] | any {$in in $val}

      # Only expand if it starts with tilde
      if ($val | str starts-with "~") {
        let expanded = $val | path expand
        if $need_quote {
          $expanded | str replace --all "\"" "\\\"" | $'"($in)"'
        } else {
          $expanded
        }
      } else if $need_quote {
        $val | str replace --all "\"" "\\\"" | $'"($in)"'
      } else {
        $val
      }
    }
}

$env.config.completions.external = {
  enable: true
  completer: { |place| fish-completer $place.command }
}


##
## Dev shell patches
##

alias nix-shell = nix-shell --run nu
alias "nix develop" = nix develop -c nu

##
## Parsers
##

# Convert from a jwt string to structured data.
# Supports both "bare" tokens and tokens prefixed with "Bearer "
def "from jwt" []: string -> record {
  def "convert-datetime" [field: string] {
    if ($in | columns | any { $in == $field }) {
      $in | update $field { $in * 1_000_000_000 | into datetime }
    } else {
      $in
    }
  }

  $in
  | split row -r '\s+' -n 2
  | if ($in.0 | str lowercase) like bearer {
      $in.1
    } else {
      $in.0
    }
  | split row .
  | {
      signature: $in.2
      header: (
        $in.0
        | decode base64 --url --nopad
        | decode
        | from json
      )
      payload: (
        $in.1
        | decode base64 --url --nopad
        | decode
        | from json
        | convert-datetime exp
        | convert-datetime iat
        | convert-datetime nbf
      )
    }
}

# Convert from json to structured data.
def "from jsonl" []: string -> table {
  from json --objects
}

# git background fetching

$env.git_background_fetch = {
  enabled: false
  job_id: null
  interval: 1min
}

if ( $env.git_background_fetch.enabled? | default false) {
  $env.config.hooks.pre_prompt = $env.config.hooks.pre_prompt?
    | default []
    | append {
        code: {
          try { job kill $env.git_background_fetch.job_id? }

          $env.git_background_fetch.job_id = job spawn -d "git background fetch" {
            loop {
              try {
                let fetch_head = git rev-parse --absolute-git-dir | path join FETCH_HEAD
                let last_fetch = ls -l $fetch_head | get -o 0.modified
                if $last_fetch != null and $last_fetch + $env.git_background_fetch.interval < (date now) {
                  git fetch --quiet
                }
              }

              sleep $env.git_background_fetch.interval
            }
          }
        }
      }
}
