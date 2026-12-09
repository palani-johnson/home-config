
# make cache dir if it doesn't exist
mkdir $nu.cache-dir

# make vendor autoload dir if it doesn't exist
mkdir ($nu.data-dir | path join "vendor" "autoload")
