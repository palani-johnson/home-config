
def __gh_json_fields_extract --wrapped [...cmd] {
  gh ...$cmd --help
  | parse "{_}JSON FIELDS\n{json_fields}\n\n{_}"
  | get -o json_fields.0
  | default ""
  | str trim
  | split row -r ',\s*'
}
