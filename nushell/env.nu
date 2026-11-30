
# make cache dir if it doesn't exist
mkdir $nu.cache-dir

# make vendor autoload dir if it doesn't exist
mkdir ($nu.data-dir | path join "vendor" "autoload")

# nu-prompt checkout, set NU_PROMPT_DIR when it is not in ~/Projects
$env.NU_LIB_DIRS = $env.NU_LIB_DIRS? | default [] | append ($env.NU_PROMPT_DIR? | default ($nu.home-path | path join "Projects" "nu-prompt"))
